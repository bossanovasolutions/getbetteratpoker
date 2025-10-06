//
//  HandPair.swift
//  Poker Trainer
//

import Foundation

struct HandPair {
    let hand1: Hand
    let hand2: Hand

    // New for L2/L3 - optional for backward compatibility with L1
    let hand1HoleCards: [Card]?
    let hand2HoleCards: [Card]?
    let board: [Card]?

    let winner: Int // 1 or 2
    let level: Int
    let explanation: String

    // Custom initializer with default values for new optional fields
    init(hand1: Hand, hand2: Hand, hand1HoleCards: [Card]? = nil, hand2HoleCards: [Card]? = nil, board: [Card]? = nil, winner: Int, level: Int, explanation: String) {
        self.hand1 = hand1
        self.hand2 = hand2
        self.hand1HoleCards = hand1HoleCards
        self.hand2HoleCards = hand2HoleCards
        self.board = board
        self.winner = winner
        self.level = level
        self.explanation = explanation
    }
}
