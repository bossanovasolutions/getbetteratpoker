//
//  BoardDisplay.swift
//  Poker Trainer
//

import SwiftUI

struct BoardDisplay: View {
    let board: [Card]

    var body: some View {
        VStack(spacing: AppSpacing.xs) {
            Text("Board")
                .font(.system(size: AppFontSize.body, design: .monospaced))
                .foregroundColor(.appTextSecondary)

            HStack(spacing: AppSpacing.xs) {
                ForEach(board.indices, id: \.self) { index in
                    PlayingCard(card: board[index])
                }
            }
        }
    }
}
