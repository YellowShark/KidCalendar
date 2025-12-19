//
//  CardView.swift
//  KidCalendar
//
//  DesignSystem/Components/
//
//  Reusable card component with consistent styling:
//  - Rounded corners (12pt)
//  - System gray 6 background
//  - Internal padding
//  - Optional tap action

import SwiftUI

struct CardView<Content: View>: View {
    let content: Content
    let action: (() -> Void)?
    
    init(action: (() -> Void)? = nil, @ViewBuilder content: () -> Content) {
        self.content = content()
        self.action = action
    }
    
    var body: some View {
        if let action = action {
            Button(action: action) {
                content
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
            }
            .buttonStyle(.plain)
        } else {
            content
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
        }
    }
}

