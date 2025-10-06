//
//  FeedbackOverlay.swift
//  Poker Trainer
//

import SwiftUI

struct FeedbackOverlay: View {
    let isCorrect: Bool
    let explanation: String?

    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            Text(isCorrect ? "Correct!" : "Incorrect")
                .font(.system(size: AppFontSize.header, design: .monospaced))
                .foregroundColor(.appTextPrimary)

            if let explanation = explanation {
                Text(explanation)
                    .font(.system(size: AppFontSize.body, design: .monospaced))
                    .foregroundColor(.appTextPrimary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(AppSpacing.md)
        .background(isCorrect ? Color.appSuccess : Color.appError)
        .overlay(
            Rectangle()
                .stroke(Color.appTextPrimary, lineWidth: 2)
        )
    }
}
