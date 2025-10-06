//
//  PlayingCard.swift
//  Poker Trainer
//

import SwiftUI

struct PlayingCard: View {
    let card: Card

    var body: some View {
        VStack(spacing: AppSpacing.xs) {
            Text(card.rankSymbol)
                .font(.system(size: AppFontSize.content, design: .monospaced))
                .foregroundColor(.black)

            Text(card.suit.rawValue)
                .font(.system(size: AppFontSize.content, design: .monospaced))
                .foregroundColor(card.suit.color)
        }
        .frame(width: 60, height: 90)
        .background(Color.white)
        .overlay(
            Rectangle()
                .stroke(Color.appTextSecondary, lineWidth: 1)
        )
    }
}
