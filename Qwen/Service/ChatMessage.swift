//
//  ChatMessage.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//

import SwiftUI

struct ChatMessage: Identifiable {
    var id = UUID().uuidString
    var model: String?
    var owner: MessageOwner
    var text: String
    
    init(owner: MessageOwner = .user, _ text: String, model: String? = nil) {
        self.owner = owner
        self.text = text
        self.model = model
    }
    
}
