//
//  ChunkyButton.swift
//  Poker Trainer
//

import SwiftUI

struct ChunkyButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: AppFontSize.body, design: .monospaced))
                .foregroundColor(.appTextPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(Color.appPrimary)
                .overlay(
                    Rectangle()
                        .stroke(Color.appTextPrimary, lineWidth: 2)
                )
        }
        .padding(.horizontal, AppSpacing.sm)
    }
}
