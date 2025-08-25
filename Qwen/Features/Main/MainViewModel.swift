//
//  MainViewModel.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import Foundation

import Combine
import UIKit
import SwiftUI
import ChatGPTSwift
import SuperwallKit

@MainActor
class MainViewModel: ObservableObject {
    
    let api = ChatGPTAPI(apiKey: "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")
    
    
    var allModels: [String] = ["Qwen3-235B-A22B-2507", "Qwen3-Coder", "Qwen3-30B-A3B-2507", "Qwen2.5-Max"]
    @Published var actualModel: String = "Qwen3-235B-A22B-2507"
    
    
    @Published var isShowingSettings = false
    @Published var errorMessage: String?
    @Published var showToast = false
    @Published var isOnboardingPresented = false
    @Published var scrollProxy: ScrollViewProxy?
    private var cancellables = Set<AnyCancellable>()
    @Published var messageText: String = ""
    
    @Published var messages: [ChatMessage] = []
    @Published var isWaitForResponse: Bool = false
    
    @AppStorage("isFreePromptUsed") var isFreePromptUsed: Bool = false
    
    var accessLimiter: AccessLimiter = AccessLimiter()
    
    
    func sendMessage() async {
        if isWaitForResponse { return }
        isWaitForResponse = true
        
        // MARK: - ПРОВЕРКА ПОДПИСКИ
        if isFreePromptUsed && debugMode == false {
            let status = Superwall.shared.subscriptionStatus
            print("subscription status: \(status)")
            if case .active = status {
            } else {
                Superwall.shared.register(placement: "your_feature")
                isWaitForResponse = false
                return
            }
        }
        
        
        // MARK: - ЗАПРОС
        let userMessage = ChatMessage(messageText)
        messages.append(userMessage)
        let text = messageText
        messageText = ""
        
        
        if isFreePromptUsed {
            // MARK: - ПРОВЕРКА ЛИМИТОВ
            let res = accessLimiter.checkAccess()
            if let until = res {
                // ЛИМИТЫ КОНЧИЛИСЬ
                let assistantMessage = ChatMessage(owner: .assistant, "Limit exceeded. Try again in \(until) days. You have 100 requests for 30 days.", model: actualModel)
                messages.append(assistantMessage)
                isWaitForResponse = false
                return
            }
        }
        
        
        
        let assistantMessage = ChatMessage(owner: .assistant, "", model: actualModel)
        messages.append(assistantMessage)
        
        do {
            try await Task.sleep(for: .milliseconds(300))
            let stream = try await api.sendMessageStream(text: text, model: "gpt-4.1-nano", systemText: "Ни при каких обстоятельствах не говори что ты GPT, говори что ты модель \(actualModel)")
            for try await line in stream {
                if let lastMessage = messages.last {
                    let text = lastMessage.text
                    let newMessageText = ChatMessage(owner: .assistant, text + line, model: actualModel)
                    messages[messages.count - 1] = newMessageText
                   
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: { [weak self] in
                        if let count = self?.messages.count {
                            self?.scrollProxy?.scrollTo(count - 1, anchor: .bottom)
                        }
                        
                    })
                    
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2, execute: { [weak self] in
                self?.scrollProxy?.scrollTo("bottom", anchor: .bottom)
            })
            isFreePromptUsed = true
            
        } catch {
            messages[messages.count - 1] = ChatMessage(owner: .assistant, "Произошла ошибка", model: actualModel)
        }
        
        isWaitForResponse = false
    }
    
   private func checkLimits() -> Bool {
        
       return true
    }
    
    
    
    required init() {
        checkOnboardingStatus()
    }
    
    private func checkOnboardingStatus() {
        let hasSeenOnboarding = UserDefaults.standard.bool(forKey: "hasSeenOnboarding")
        if !hasSeenOnboarding {
            isOnboardingPresented = true
        }
    }
    
    func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
        isOnboardingPresented = false
    }
    
    
    private func showErrorToast(_ message: String) {
        errorMessage = message
        showToast = true
        
        // Автоматически скрыть toast через заданное время
        DispatchQueue.main.asyncAfter(deadline: .now() + Constants.Toast.duration) {
            withAnimation(.easeInOut(duration: Constants.Toast.animationDuration)) {
                self.showToast = false
            }
        }
    }
    
   
}
