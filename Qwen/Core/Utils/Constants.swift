//
//  Constants.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//


import SwiftUI

struct Constants {
    struct Colors {
        static let primary = Color.bg
        static let secondary = Color.black
    }
    
    struct Fonts {
        static let title = Font.largeTitle
        static let headline = Font.headline
        static let body = Font.body
        static let caption = Font.caption
    }
    
    struct Spacing {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let extraLarge: CGFloat = 32
    }
    
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let extraLarge: CGFloat = 25
    }
    
    struct API {
        static let baseURL = ""
        static let timeout: TimeInterval = 30
    }
    
    struct UserDefaults {
        static let hasSeenOnboarding = "hasSeenOnboarding"
        static let lastGeneratedImage = "lastGeneratedImage"
    }
    
    struct Toast {
        static let duration: TimeInterval = 3.0
        static let animationDuration: Double = 0.3
    }
} 
