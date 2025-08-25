//
//  FooterView.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import SwiftUI

struct FooterView: View {
    @Environment(\.safeAreaInsets) private var safeAreaInsets
//    @Binding var text: String
    @Binding var isWaiting: Bool
    var onPrivacyPolicy: () -> Void
    var onTextSubmit: () -> Void
    
    var body: some View {
        VStack {
            HStack{
                
                Button(action: {
                    
                }, label: {
                    RoundedRectangle(cornerRadius: 44/2)
                        .frame(width: 44, height: 44)
                        .foregroundStyle(Color.white.opacity(0.04))
                        .overlay{
                            Image(systemName: "plus")
                                .foregroundStyle(.white)
                        }
                })
                .padding(12)
                .contentShape(Rectangle())
                .buttonStyle(.plain)
                .hidden()
                
                
                Spacer()
                
                Button(action: {
                 
                        onTextSubmit()
                    
                }, label: {
                   
                    RoundedRectangle(cornerRadius: 44/2)
                    
                        .frame(width: 44, height: 44)
                        .foregroundStyle(Color("primaryColor"))
                        .overlay{
                            if isWaiting {
                                ProgressView()
                            }
                            else {
                                Image(systemName: "arrow.up")
                                    .foregroundStyle(.white)
                            }
                        }
                    
                })
                .padding(12)
                .contentShape(Rectangle())
                .buttonStyle(.plain)
                
            }
           
            
            Group {
                VStack {
                    Text("By messaging Qwen, you agree to our")
                        .foregroundColor(Color(red: 0.93, green: 0.93, blue: 0.93).opacity(0.42))
                    HStack(spacing: 0) {
                        
                        Button(action: {
                            onPrivacyPolicy()
                        }, label: {
                            Text("Terms of Service").underline()
                        })
                        .underline()
                        .buttonStyle(.plain)
                        Text(" and have read our ")
                            .foregroundColor(Color(red: 0.93, green: 0.93, blue: 0.93).opacity(0.42))
                        Button(action: {
                            onPrivacyPolicy()
                        }, label: {
                            Text("Privacy Policy").underline()
                        })
                        .underline()
                        .buttonStyle(.plain)
                        Text(".")
                            .foregroundColor(Color(red: 0.93, green: 0.93, blue: 0.93).opacity(0.42))
                    }
                }
            }
            .font(.caption2)
            .multilineTextAlignment(.center)
            .padding(.horizontal)
        } .padding(.bottom, safeAreaInsets.bottom)
    }
}
