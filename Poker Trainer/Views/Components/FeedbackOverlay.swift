//
//  FeedbackOverlay.swift
//  Poker Trainer
//

import SwiftUI

struct FeedbackOverlay: View {
    let isCorrect: Bool
    let explanation: String?
    let onDismiss: (() -> Void)?

    var body: some View {
        ScrollView {
            VStack(spacing: AppSpacing.md) {
                Text(isCorrect ? "Correct!" : "Incorrect")
                    .font(.system(size: AppFontSize.header, design: .monospaced))
                    .foregroundColor(.appTextPrimary)

                if let explanation = explanation {
                    Text(explanation)
                        .font(.system(size: AppFontSize.body, design: .monospaced))
                        .foregroundColor(.appTextPrimary)
                        .multilineTextAlignment(.center)
                }

                if !isCorrect, let onDismiss = onDismiss {
                    Button(action: onDismiss) {
                        Text("GOT IT!")
                            .font(.system(size: AppFontSize.body, design: .monospaced))
                            .foregroundColor(.appBackground)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color.appPrimary)
                            .overlay(
                                Rectangle()
                                    .stroke(Color.appTextPrimary, lineWidth: 2)
                            )
                    }
                    .padding(.horizontal, AppSpacing.md)
                }
            }
            .padding(AppSpacing.md)
        }
        .frame(maxHeight: 400)
        .background(isCorrect ? Color.appSuccess : Color.appError)
        .overlay(
            Rectangle()
                .stroke(Color.appTextPrimary, lineWidth: 2)
        )
    }
}
