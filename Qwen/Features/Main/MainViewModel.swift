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

@MainActor
class MainViewModel: ObservableObject {
    
    @Published var isGenerating = false
    @Published var errorMessage: String?
    @Published var showToast = false
    @Published var isOnboardingPresented = false
    
    @Published var messages: [String] = []
    
    @Published var scrollProxy: ScrollViewProxy?
    
    private var cancellables = Set<AnyCancellable>()
    
    required init() {
        checkOnboardingStatus()
    }
    
    private func checkOnboardingStatus() {
        let hasSeenOnboarding = UserDefaults.standard.bool(forKey: "hasSeenOnboarding")
        if hasSeenOnboarding {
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
