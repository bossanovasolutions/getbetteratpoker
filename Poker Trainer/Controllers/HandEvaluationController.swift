//
//  HandEvaluationController.swift
//  Poker Trainer
//

import Foundation

class HandEvaluationController {
    private let handComparisonController = HandComparisonController()

    /// Evaluates best 5-card poker hand from 2 hole cards + 5 board cards
    func evaluateBestHand(holeCards: [Card], board: [Card]) -> Hand {
        let allCards = holeCards + board
        var bestHand: Hand?

        // Generate all possible 5-card combinations from 7 cards
        let combinations = generateCombinations(from: allCards, choose: 5)

        for cards in combinations {
            let hand = evaluateHand(cards: cards)
            if bestHand == nil {
                bestHand = hand
            } else if let best = bestHand {
                let comparison = handComparisonController.compareHands(hand1: hand, hand2: best)
                if comparison == 1 {
                    bestHand = hand
                }
            }
        }

        return bestHand!
    }

    /// Compares two hands given shared board
    func compareHands(hand1HoleCards: [Card],
                     hand2HoleCards: [Card],
                     board: [Card]) -> (winner: Int, hand1: Hand, hand2: Hand) {
        let hand1 = evaluateBestHand(holeCards: hand1HoleCards, board: board)
        let hand2 = evaluateBestHand(holeCards: hand2HoleCards, board: board)

        let winner = handComparisonController.compareHands(hand1: hand1, hand2: hand2)
        return (winner: winner, hand1: hand1, hand2: hand2)
    }

    // MARK: - Private Helper Methods

    private func evaluateHand(cards: [Card]) -> Hand {
        let sortedCards = cards.sorted { $0.rank > $1.rank }
        let ranks = sortedCards.map { $0.rank }

        // Check for flush
        let isFlush = Set(sortedCards.map { $0.suit }).count == 1

        // Check for straight
        let isStraight = checkStraight(ranks: ranks)

        // Count ranks
        var rankCounts: [Int: Int] = [:]
        for rank in ranks {
            rankCounts[rank, default: 0] += 1
        }

        let counts = rankCounts.values.sorted(by: >)
        let ranksSortedByCount = rankCounts.sorted { $0.value > $1.value || ($0.value == $1.value && $0.key > $1.key) }

        // Determine hand rank and tiebreakers
        if isStraight && isFlush {
            return Hand(cards: sortedCards, rank: .straightFlush, tieBreakers: [ranks[0]])
        } else if counts == [4, 1] {
            let quad = ranksSortedByCount[0].key
            let kicker = ranksSortedByCount[1].key
            return Hand(cards: sortedCards, rank: .fourOfAKind, tieBreakers: [quad, kicker])
        } else if counts == [3, 2] {
            let trips = ranksSortedByCount[0].key
            let pair = ranksSortedByCount[1].key
            return Hand(cards: sortedCards, rank: .fullHouse, tieBreakers: [trips, pair])
        } else if isFlush {
            return Hand(cards: sortedCards, rank: .flush, tieBreakers: ranks)
        } else if isStraight {
            return Hand(cards: sortedCards, rank: .straight, tieBreakers: [ranks[0]])
        } else if counts == [3, 1, 1] {
            let trips = ranksSortedByCount[0].key
            let kickers = ranksSortedByCount.dropFirst().map { $0.key }.sorted(by: >)
            return Hand(cards: sortedCards, rank: .threeOfAKind, tieBreakers: [trips] + kickers)
        } else if counts == [2, 2, 1] {
            let pairs = ranksSortedByCount.prefix(2).map { $0.key }.sorted(by: >)
            let kicker = ranksSortedByCount[2].key
            return Hand(cards: sortedCards, rank: .twoPair, tieBreakers: pairs + [kicker])
        } else if counts == [2, 1, 1, 1] {
            let pair = ranksSortedByCount[0].key
            let kickers = ranksSortedByCount.dropFirst().map { $0.key }.sorted(by: >)
            return Hand(cards: sortedCards, rank: .pair, tieBreakers: [pair] + kickers)
        } else {
            return Hand(cards: sortedCards, rank: .highCard, tieBreakers: ranks)
        }
    }

    private func checkStraight(ranks: [Int]) -> Bool {
        let sortedRanks = ranks.sorted(by: >)

        // Check for regular straight
        for i in 0..<sortedRanks.count - 4 {
            if sortedRanks[i] - sortedRanks[i + 4] == 4 {
                return true
            }
        }

        // Check for A-2-3-4-5 (wheel)
        if sortedRanks.contains(14) && sortedRanks.contains(5) &&
           sortedRanks.contains(4) && sortedRanks.contains(3) &&
           sortedRanks.contains(2) {
            return true
        }

        return false
    }

    private func generateCombinations<T>(from array: [T], choose k: Int) -> [[T]] {
        guard k > 0 && k <= array.count else { return [] }
        guard k < array.count else { return [array] }

        var result: [[T]] = []

        func combine(start: Int, current: [T]) {
            if current.count == k {
                result.append(current)
                return
            }

            for i in start..<array.count {
                combine(start: i + 1, current: current + [array[i]])
            }
        }

        combine(start: 0, current: [])
        return result
    }
}
