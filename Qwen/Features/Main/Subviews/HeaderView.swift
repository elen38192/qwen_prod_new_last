//
//  HeaderView.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//


import SwiftUI

struct HeaderView: View {
    @Environment(\.safeAreaInsets) private var safeAreaInsets
    var onNewChat: () -> Void
    var body: some View {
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
            
            Button(action: {}){
                RoundedRectangle(cornerRadius: 12)
                    .frame(width: 189, height: 44)
                    .foregroundColor(.white.opacity(0.04))
                    .overlay{
                        HStack {
                            Text("Qwen-235B-A23455334")
                                .lineLimit(1)
                            Image(systemName: "chevron.down")
                        }.padding()
                    }
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            Button(action: {
                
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
}
