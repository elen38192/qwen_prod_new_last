//
//  OnboardingView.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import SwiftUI

struct OnboardingView: View {
    
    @Environment(\.dismiss) private var dismiss
    let onComplete: () -> Void
    
    @State private var currentPage = 0
    
    private let pages = [
        OnboardingPage(
            title: "Quick and accurate answers",
            subtitle: "Ask questions, share your thoughts, or just chat - the AI will understand",
            imageName: "on1"
            
        ),
        OnboardingPage(
            title: "One AI - millions of answers",
            subtitle: "Tips, ideas, texts, codes, explanations - all in one place",
            imageName: "on2"
            
        ),
        OnboardingPage(
            title: "Always there when you need him",
            subtitle: " Run it and ask a question - the AI will do the rest",
            imageName: "on3"
            
        ),
    ]
    
    var body: some View {
        ZStack {
            // Background
            Color.bg
                .ignoresSafeArea()
            
            // Background pattern
            Image("onBg")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .padding(.top, 147)
                .ignoresSafeArea()
            
            ZStack {
                // Все изображения в одном ZStack с разной opacity
                Image("on1")
                    .resizable()
                    .frame(width: 264, height: 578)
                    .offset(x: 0, y: 283)
                    .opacity(currentPage == 0 ? 1 : 0)
                
                Image("on2")
                    .resizable()
                    .frame(width: 264, height: 578)
                    .offset(x: 0, y: 170)
                    .opacity(currentPage == 1 ? 1 : 0)
                
                Image("on3")
                    .resizable()
                    .frame(width: 264, height: 578)
                    .offset(x: 0, y: 170)
                    .opacity(currentPage == 2 ? 1 : 0)
            }
            VStack(spacing: 40) {
                
                VStack(spacing: 30) {
                    if currentPage == 0 {
                        VStack(spacing: 10) {
                            Image("logo")
                                .resizable()
                                .frame(width: 90, height: 90)
                            
                            
                        }
                    }
                    VStack(spacing: 16) {
                        Text(pages[currentPage].title)
                            .font(.system(size: 28, weight: .medium))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        if !pages[currentPage].subtitle.isEmpty {
                            Text(pages[currentPage].subtitle)
                                .font(.system(size: 16, weight: .regular))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 32)
                        }
                    }
                }
                .padding(.top, 100)
                
                
                Spacer()
                ZStack{
                    
                    VStack{
                        
                        Rectangle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.bg,
                                        Color.bg.opacity(0)
                                    ]),
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            )
                            .frame(height: 192)
                        
                    }
                    
                    // Navigation
                    VStack(spacing: 20) {

                        // Navigation buttons
                        HStack(spacing: 16) {
                            if currentPage > 0 {
                                Button("Back") {
                                    withAnimation(.easeInOut(duration: 0.3)) {
                                        currentPage -= 1
                                    }
                                }
                                .foregroundColor(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(Color.gray.opacity(0.4))
                                .cornerRadius(25)
                                .font(.system(size: 16, weight: .medium))
                            }
                            
                            Button(currentPage == pages.count - 1 ? "GET STARTED" : "NEXT") {
                                if currentPage == pages.count - 1 {
                                    onComplete()
                                    dismiss()
                                } else {
                                    withAnimation(.easeInOut(duration: 0.3)) {
                                        currentPage += 1
                                    }
                                }
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 52)
                            .padding(.vertical, 16)
                            .background(Color("primaryColor"))
                            .cornerRadius(25)
                            .font(.system(size: 16, weight: .bold))
                        }
                        
                        // Page indicators
                        HStack(spacing: 8) {
                            ForEach(0..<pages.count, id: \.self) { index in
                                Circle()
                                    .fill(index == currentPage ? Color("primaryColor") : Color("secondaryColor"))
                                    .frame(width: 8, height: 8)
                            }
                        }
                        
                    }
                }
                
            }
        }
        .animation(.easeInOut(duration: 0.3), value: currentPage)
        
    }
}

struct OnboardingPage {
    let title: String
    let subtitle: String
    let imageName: String
}

#Preview {
    OnboardingView(){}
}
