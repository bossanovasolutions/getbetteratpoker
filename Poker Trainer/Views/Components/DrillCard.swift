//
//  DrillCard.swift
//  Poker Trainer
//

import SwiftUI

struct DrillCard: View {
    let title: String
    let level: Int
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: AppSpacing.sm) {
                Text(title)
                    .font(.system(size: AppFontSize.header, design: .monospaced))
                    .foregroundColor(.appTextPrimary)

                Text("Level \(level)")
                    .font(.system(size: AppFontSize.body, design: .monospaced))
                    .foregroundColor(.appTextSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(AppSpacing.md)
            .background(Color.appPrimary.opacity(0.1))
            .overlay(
                Rectangle()
                    .stroke(Color.appPrimary, lineWidth: 2)
            )
        }
        .padding(.horizontal, AppSpacing.sm)
    }
}
