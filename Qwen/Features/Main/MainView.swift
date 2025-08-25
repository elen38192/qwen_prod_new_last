//
//  MainView.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import SwiftUI

struct MainView: View {
    
    // MARK: - Properties

    @Environment(\.safeAreaInsets) private var safeAreaInsets

    @StateObject private var viewModel = MainViewModel()
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()
            
            mainContent
        }
        .fullScreenCover(isPresented: $viewModel.isOnboardingPresented) {
            OnboardingView(onComplete: viewModel.completeOnboarding)
                .interactiveDismissDisabled(true)
        }
        .sheet(isPresented: $viewModel.isShowingSettings) {
            SettingsSheet()
        }
    }
    
    // MARK: - Subviews
    
    private var mainContent: some View {
        VStack(spacing: 0) {
            headerView
            
            Spacer()
            
            messagesContent
            
            Spacer()
            
            messageInputView
        }
        .ignoresSafeArea(.container)
    }
    
    @ViewBuilder
    private var messagesContent: some View {
        if viewModel.messages.isEmpty {
            emptyStateView
        } else {
            messagesListView
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Image("logo")
                .resizable()
                .frame(width: 110, height: 110)
            
            Text("Good afternoon\nAsk Qwen, Know More")
                .font(.system(size: 28, weight: .semibold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
        }
        .onTapGesture(perform: hideKeyboard)
    }
    
    private var messagesListView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.messages.indices, id: \.self) { index in
                        MessageBubble(chatMessage: viewModel.messages[index], isFirst: index == 0)
                            .id(index)
                    }
                    
                    bottomAnchorView
                }
                .padding(.top, 16)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.immediately)
            .onAppear {
                viewModel.scrollProxy = proxy
                scrollToBottom(proxy: proxy)
            }
            .onChange(of: viewModel.messages.count) { _ in
                scrollToBottom(proxy: proxy)
            }
        }
    }
    
    private var bottomAnchorView: some View {
        Rectangle()
            .frame(height: 0)
            .foregroundStyle(.clear)
            .id("bottom")
    }
    
    private var messageInputView: some View {
        VStack(spacing: 0) {
            messageTextField
            
            FooterView(isWaiting: $viewModel.isWaitForResponse, onPrivacyPolicy: onSettingsTapped, onTextSubmit: submitMessage)
        }
        .frame(maxWidth: .infinity)
        .frame(minHeight: 200)
        .background(messageInputBackground)
        .overlay(messageInputBorder)
    }
    
    private var messageTextField: some View {
        TextField("How can I help you today?", text: $viewModel.messageText, axis: .vertical)
            .foregroundColor(.white)
            .lineLimit(3)
            .padding(.vertical, 16)
            .padding(.horizontal, 16)
            .accentColor(.white)
            .background(bottomDivider)
            .fixedSize(horizontal: false, vertical: true)
    }
    
    private var bottomDivider: some View {
        VStack {
            Spacer()
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.white.opacity(0.1))
        }
    }
    
    private var headerView: some View {

                HStack{
                    Button(action: {
                        onNewChat()
                    }, label: {
                        Image("newChatIcon")
                            .resizable()
                            .frame(width: 20, height: 20)
                    })
                    .padding()
                    .padding(.leading, 30)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                    
                    Spacer()
                    
                    Menu {
                        ForEach(viewModel.allModels, id: \.self) { model in
                            Button(model) {
                                viewModel.actualModel = model
                                // Дополнительные действия при выборе модели
                            }
                        }
                    } label: {
                        RoundedRectangle(cornerRadius: 12)
                            .frame(width: 189, height: 44)
                            .foregroundColor(.white.opacity(0.04))
                            .overlay {
                                HStack {
                                    Text(viewModel.actualModel)
                                        .lineLimit(1)
                                    Image(systemName: "chevron.down")
                                }
                                .padding()
                            }
                    }
                    .buttonStyle(.plain)
                    
                    Spacer()
                    
                    Button(action: {
                        onSettingsTapped()
                    }, label: {
                        Image(systemName: "gearshape")
                            .resizable()
                            .frame(width: 20, height: 20)
                    })
                    .padding()
                    .padding(.trailing, 30)
                    .frame(width: 40, height: 40)
                    .contentShape(Rectangle())
                    .buttonStyle(.plain)
                    
                }
                .padding(.top, safeAreaInsets.top)
            }
        
    
    
    private var messageInputBackground: some View {
        Color(red: 0.17, green: 0.17, blue: 0.19)
            .clipShape(
                TopRoundedCornersShape(
                    radius: 24,
                    corners: [.topLeft, .topRight]
                )
            )
    }
    
    private var messageInputBorder: some View {
        TopRoundedCornersShape(
            radius: 24,
            corners: [.topLeft, .topRight]
        )
        .stroke(Color(red: 0.93, green: 0.93, blue: 0.93).opacity(0.12), lineWidth: 1)
    }
    
    // MARK: - Methods
    private func onNewChat() {
        if viewModel.isWaitForResponse { return }
        withAnimation(.smooth(duration: 0.2)){
            viewModel.messages.removeAll()
            viewModel.messageText = ""
        }
    }
    
    private func submitMessage() {
        if viewModel.messageText.isEmpty { return }
        hideKeyboard()
        print("test2")
        Task{
            await viewModel.sendMessage()
        }
    }
    
    private func onSettingsTapped() {
        viewModel.isShowingSettings.toggle()
    }
    
    private func scrollToBottom(proxy: ScrollViewProxy) {
        withAnimation(.easeOut(duration: 0.3)) {
            proxy.scrollTo("bottom", anchor: .bottom)
        }
    }
    
    private func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}

// MARK: - Supporting Views

struct MessageBubble: View {
    let chatMessage: ChatMessage
    let isFirst: Bool
    
    var body: some View {
        HStack {
            if chatMessage.owner == .user {Spacer()}
            VStack{
                if chatMessage.owner == .assistant {
                    HStack{
                        Text(chatMessage.model ?? "")
                            .foregroundStyle(.secondary)
                        Spacer()
                    }
                    .padding(.bottom)
                    .padding(.leading, 3)
                }
                HStack{
                    Text(chatMessage.text)
                        .textSelection(.enabled)
                        .padding(chatMessage.owner == .user ? 12 : 0)
                        .background {
                            if chatMessage.owner == .user {  RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white.opacity(0.04))}
                        }
                        .padding(.top, isFirst ? 16 : 0)
                    if chatMessage.owner == .assistant {Spacer()}
                }
            }
            .padding(5)
            if chatMessage.owner == .assistant {Spacer()}
        }
        .padding(.horizontal)
        .padding(.trailing, chatMessage.owner == .user ? 0 : 16)
        .padding(.leading, chatMessage.owner == .assistant ? 0 : 16)
    }
}

struct TopRoundedCornersShape: Shape {
    var radius: CGFloat
    var corners: UIRectCorner
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

// MARK: - Extensions

extension Color {
    static let background = Color("bg")
}

// MARK: - Preview

#Preview {
    MainView()
}
