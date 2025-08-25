//
//  SettingsSheet.swift
//  Qwen
//
//  Created by Максим Яшин on 24.08.2025.
//


import SwiftUI
import SuperwallKit

struct SettingsSheet: View {
    // Для управления открытием второй sheet
    @State private var selectedSection: InfoSection? = nil
    @Environment(\.dismiss) private var dissmiss
    
    // Типы разделов
    enum InfoSection: String, Identifiable {
        case privacyPolicy
        case terms
        
        var id: String { rawValue }
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Restore Subs
                Button(action: {
                    Task {
                        await Superwall.shared.restorePurchases()
                    }
                }) {
                    Text("Restore Purchases")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                
                
                Divider().background(Color.gray.opacity(0.5))
                
                // Privacy Policy
                Button(action: { selectedSection = .privacyPolicy }) {
                    Text("Privacy Policy")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                
                Divider().background(Color.gray.opacity(0.5))
                
                // Terms
                Button(action: { selectedSection = .terms }) {
                    Text("Terms and Conditions")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                }
                
               
                
                Spacer()
            }
            .padding(.top, 20)
            .background(Color(.systemBackground))
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedSection) { section in
                InfoDetailView(section: section)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") {
                        dissmiss()
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
        .presentationDetents([.medium]) 
    }
}
