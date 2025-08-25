//
//  QwenApp.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import SwiftUI
import SuperwallKit

let debugMode: Bool = false

@main
struct QwenApp: App {
    
    init() {
        
       setupSuperwall() // Инициализация при запуске приложения
     }
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .preferredColorScheme(.dark)
                .onOpenURL { url in Superwall.handleDeepLink(url) }
        }
    }
    
    private func setupSuperwall() {
        Superwall.configure(apiKey: "pk_6WpooQ-YBW-bFfylLINo6")
    }
}
