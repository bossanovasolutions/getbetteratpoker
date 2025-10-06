//
//  HandComparisonController.swift
//  Poker Trainer
//

import Foundation

class HandComparisonController {

    /// Compares two poker hands and returns the winner (1 or 2)
    /// - Parameters:
    ///   - hand1: First hand
    ///   - hand2: Second hand
    /// - Returns: 1 if hand1 wins, 2 if hand2 wins
    func compareHands(hand1: Hand, hand2: Hand) -> Int {
        // First compare by hand rank
        if hand1.rank != hand2.rank {
            return hand1.rank > hand2.rank ? 1 : 2
        }

        // Same rank, compare tiebreakers
        return compareTieBreakers(hand1.tieBreakers, hand2.tieBreakers)
    }

    private func compareTieBreakers(_ tieBreakers1: [Int], _ tieBreakers2: [Int]) -> Int {
        let count = min(tieBreakers1.count, tieBreakers2.count)

        for i in 0..<count {
            if tieBreakers1[i] != tieBreakers2[i] {
                return tieBreakers1[i] > tieBreakers2[i] ? 1 : 2
            }
        }

        // If all tiebreakers are equal, it's a tie - return hand 1 by default
        return 1
    }
}
