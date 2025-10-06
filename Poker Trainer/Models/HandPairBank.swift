//
//  HandPairBank.swift
//  Poker Trainer
//

import Foundation

class HandPairBank {

    static let level1Pairs: [HandPair] = [
        // Pair vs Two Pair
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)],
                rank: .pair,
                tieBreakers: [13]
            ),
            hand2: Hand(
                cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .diamonds),
                       Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .clubs)],
                rank: .twoPair,
                tieBreakers: [10, 8]
            ),
            winner: 2,
            level: 1,
            explanation: "Two Pair beats One Pair"
        ),

        // Two Pair vs Three of a Kind
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts),
                       Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs)],
                rank: .twoPair,
                tieBreakers: [14, 13]
            ),
            hand2: Hand(
                cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts),
                       Card(rank: 9, suit: .diamonds)],
                rank: .threeOfAKind,
                tieBreakers: [9]
            ),
            winner: 2,
            level: 1,
            explanation: "Three of a Kind beats Two Pair"
        ),

        // Three of a Kind vs Straight
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts),
                       Card(rank: 14, suit: .diamonds)],
                rank: .threeOfAKind,
                tieBreakers: [14]
            ),
            hand2: Hand(
                cards: [Card(rank: 9, suit: .spades), Card(rank: 10, suit: .hearts),
                       Card(rank: 11, suit: .diamonds), Card(rank: 12, suit: .clubs),
                       Card(rank: 13, suit: .spades)],
                rank: .straight,
                tieBreakers: [13]
            ),
            winner: 2,
            level: 1,
            explanation: "Straight beats Three of a Kind"
        ),

        // Straight vs Flush
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 10, suit: .spades), Card(rank: 11, suit: .hearts),
                       Card(rank: 12, suit: .diamonds), Card(rank: 13, suit: .clubs),
                       Card(rank: 14, suit: .spades)],
                rank: .straight,
                tieBreakers: [14]
            ),
            hand2: Hand(
                cards: [Card(rank: 2, suit: .hearts), Card(rank: 5, suit: .hearts),
                       Card(rank: 7, suit: .hearts), Card(rank: 9, suit: .hearts),
                       Card(rank: 13, suit: .hearts)],
                rank: .flush,
                tieBreakers: [13, 9, 7, 5, 2]
            ),
            winner: 2,
            level: 1,
            explanation: "Flush beats Straight"
        ),

        // Flush vs Full House
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 2, suit: .diamonds), Card(rank: 6, suit: .diamonds),
                       Card(rank: 8, suit: .diamonds), Card(rank: 10, suit: .diamonds),
                       Card(rank: 14, suit: .diamonds)],
                rank: .flush,
                tieBreakers: [14, 10, 8, 6, 2]
            ),
            hand2: Hand(
                cards: [Card(rank: 5, suit: .spades), Card(rank: 5, suit: .hearts),
                       Card(rank: 5, suit: .diamonds), Card(rank: 9, suit: .clubs),
                       Card(rank: 9, suit: .spades)],
                rank: .fullHouse,
                tieBreakers: [5, 9]
            ),
            winner: 2,
            level: 1,
            explanation: "Full House beats Flush"
        ),

        // Full House vs Four of a Kind
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts),
                       Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .clubs),
                       Card(rank: 13, suit: .spades)],
                rank: .fullHouse,
                tieBreakers: [14, 13]
            ),
            hand2: Hand(
                cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts),
                       Card(rank: 7, suit: .diamonds), Card(rank: 7, suit: .clubs)],
                rank: .fourOfAKind,
                tieBreakers: [7]
            ),
            winner: 2,
            level: 1,
            explanation: "Four of a Kind beats Full House"
        ),

        // Four of a Kind vs Straight Flush
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts),
                       Card(rank: 14, suit: .diamonds), Card(rank: 14, suit: .clubs)],
                rank: .fourOfAKind,
                tieBreakers: [14]
            ),
            hand2: Hand(
                cards: [Card(rank: 5, suit: .hearts), Card(rank: 6, suit: .hearts),
                       Card(rank: 7, suit: .hearts), Card(rank: 8, suit: .hearts),
                       Card(rank: 9, suit: .hearts)],
                rank: .straightFlush,
                tieBreakers: [9]
            ),
            winner: 2,
            level: 1,
            explanation: "Straight Flush beats Four of a Kind"
        ),

        // High Card vs Pair
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts),
                       Card(rank: 12, suit: .diamonds)],
                rank: .highCard,
                tieBreakers: [14, 13, 12]
            ),
            hand2: Hand(
                cards: [Card(rank: 2, suit: .clubs), Card(rank: 2, suit: .spades)],
                rank: .pair,
                tieBreakers: [2]
            ),
            winner: 2,
            level: 1,
            explanation: "One Pair beats High Card"
        ),

        // Pair vs Pair (different ranks)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts)],
                rank: .pair,
                tieBreakers: [7]
            ),
            hand2: Hand(
                cards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .diamonds)],
                rank: .pair,
                tieBreakers: [14]
            ),
            winner: 2,
            level: 1,
            explanation: "Pair of Aces beats Pair of Sevens"
        ),

        // Trips vs Trips (different ranks)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 6, suit: .spades), Card(rank: 6, suit: .hearts),
                       Card(rank: 6, suit: .diamonds)],
                rank: .threeOfAKind,
                tieBreakers: [6]
            ),
            hand2: Hand(
                cards: [Card(rank: 10, suit: .clubs), Card(rank: 10, suit: .spades),
                       Card(rank: 10, suit: .hearts)],
                rank: .threeOfAKind,
                tieBreakers: [10]
            ),
            winner: 2,
            level: 1,
            explanation: "Trip Tens beats Trip Sixes"
        ),

        // Two Pair vs Two Pair (different top pair)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts),
                       Card(rank: 5, suit: .diamonds), Card(rank: 5, suit: .clubs)],
                rank: .twoPair,
                tieBreakers: [9, 5]
            ),
            hand2: Hand(
                cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .diamonds),
                       Card(rank: 6, suit: .hearts), Card(rank: 6, suit: .clubs)],
                rank: .twoPair,
                tieBreakers: [13, 6]
            ),
            winner: 2,
            level: 1,
            explanation: "Kings and Sixes beats Nines and Fives"
        ),

        // Flush vs Flush (different high card)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 2, suit: .clubs), Card(rank: 5, suit: .clubs),
                       Card(rank: 7, suit: .clubs), Card(rank: 9, suit: .clubs),
                       Card(rank: 11, suit: .clubs)],
                rank: .flush,
                tieBreakers: [11, 9, 7, 5, 2]
            ),
            hand2: Hand(
                cards: [Card(rank: 3, suit: .hearts), Card(rank: 4, suit: .hearts),
                       Card(rank: 6, suit: .hearts), Card(rank: 8, suit: .hearts),
                       Card(rank: 14, suit: .hearts)],
                rank: .flush,
                tieBreakers: [14, 8, 6, 4, 3]
            ),
            winner: 2,
            level: 1,
            explanation: "Ace-high Flush beats Jack-high Flush"
        ),

        // Straight vs Straight (different high card)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 6, suit: .spades), Card(rank: 7, suit: .hearts),
                       Card(rank: 8, suit: .diamonds), Card(rank: 9, suit: .clubs),
                       Card(rank: 10, suit: .spades)],
                rank: .straight,
                tieBreakers: [10]
            ),
            hand2: Hand(
                cards: [Card(rank: 9, suit: .hearts), Card(rank: 10, suit: .diamonds),
                       Card(rank: 11, suit: .clubs), Card(rank: 12, suit: .spades),
                       Card(rank: 13, suit: .hearts)],
                rank: .straight,
                tieBreakers: [13]
            ),
            winner: 2,
            level: 1,
            explanation: "King-high Straight beats Ten-high Straight"
        ),

        // Full House vs Full House (different trips)
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts),
                       Card(rank: 8, suit: .diamonds), Card(rank: 13, suit: .clubs),
                       Card(rank: 13, suit: .spades)],
                rank: .fullHouse,
                tieBreakers: [8, 13]
            ),
            hand2: Hand(
                cards: [Card(rank: 11, suit: .clubs), Card(rank: 11, suit: .spades),
                       Card(rank: 11, suit: .hearts), Card(rank: 6, suit: .diamonds),
                       Card(rank: 6, suit: .clubs)],
                rank: .fullHouse,
                tieBreakers: [11, 6]
            ),
            winner: 2,
            level: 1,
            explanation: "Jacks full beats Eights full"
        ),

        // Four of a Kind vs Four of a Kind
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 5, suit: .spades), Card(rank: 5, suit: .hearts),
                       Card(rank: 5, suit: .diamonds), Card(rank: 5, suit: .clubs)],
                rank: .fourOfAKind,
                tieBreakers: [5]
            ),
            hand2: Hand(
                cards: [Card(rank: 12, suit: .spades), Card(rank: 12, suit: .hearts),
                       Card(rank: 12, suit: .diamonds), Card(rank: 12, suit: .clubs)],
                rank: .fourOfAKind,
                tieBreakers: [12]
            ),
            winner: 2,
            level: 1,
            explanation: "Quad Queens beats Quad Fives"
        ),

        // Additional clear comparisons for variety
        HandPair(
            hand1: Hand(
                cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts)],
                rank: .pair,
                tieBreakers: [11]
            ),
            hand2: Hand(
                cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .diamonds),
                       Card(rank: 3, suit: .hearts), Card(rank: 3, suit: .clubs)],
                rank: .twoPair,
                tieBreakers: [8, 3]
            ),
            winner: 2,
            level: 1,
            explanation: "Two Pair beats One Pair"
        ),

        HandPair(
            hand1: Hand(
                cards: [Card(rank: 12, suit: .clubs), Card(rank: 12, suit: .spades),
                       Card(rank: 12, suit: .hearts)],
                rank: .threeOfAKind,
                tieBreakers: [12]
            ),
            hand2: Hand(
                cards: [Card(rank: 2, suit: .clubs), Card(rank: 3, suit: .clubs),
                       Card(rank: 4, suit: .clubs), Card(rank: 5, suit: .clubs),
                       Card(rank: 6, suit: .clubs)],
                rank: .straightFlush,
                tieBreakers: [6]
            ),
            winner: 2,
            level: 1,
            explanation: "Straight Flush beats Three of a Kind"
        ),

        HandPair(
            hand1: Hand(
                cards: [Card(rank: 3, suit: .spades), Card(rank: 3, suit: .hearts)],
                rank: .pair,
                tieBreakers: [3]
            ),
            hand2: Hand(
                cards: [Card(rank: 10, suit: .diamonds), Card(rank: 10, suit: .clubs)],
                rank: .pair,
                tieBreakers: [10]
            ),
            winner: 2,
            level: 1,
            explanation: "Pair of Tens beats Pair of Threes"
        ),

        HandPair(
            hand1: Hand(
                cards: [Card(rank: 4, suit: .spades), Card(rank: 5, suit: .hearts),
                       Card(rank: 6, suit: .diamonds), Card(rank: 7, suit: .clubs),
                       Card(rank: 8, suit: .spades)],
                rank: .straight,
                tieBreakers: [8]
            ),
            hand2: Hand(
                cards: [Card(rank: 2, suit: .diamonds), Card(rank: 2, suit: .clubs),
                       Card(rank: 2, suit: .hearts), Card(rank: 11, suit: .spades),
                       Card(rank: 11, suit: .diamonds)],
                rank: .fullHouse,
                tieBreakers: [2, 11]
            ),
            winner: 2,
            level: 1,
            explanation: "Full House beats Straight"
        ),

        HandPair(
            hand1: Hand(
                cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts)],
                rank: .pair,
                tieBreakers: [9]
            ),
            hand2: Hand(
                cards: [Card(rank: 13, suit: .clubs), Card(rank: 13, suit: .diamonds)],
                rank: .pair,
                tieBreakers: [13]
            ),
            winner: 2,
            level: 1,
            explanation: "Pair of Kings beats Pair of Nines"
        ),

        HandPair(
            hand1: Hand(
                cards: [Card(rank: 2, suit: .spades), Card(rank: 3, suit: .hearts),
                       Card(rank: 4, suit: .diamonds), Card(rank: 5, suit: .clubs),
                       Card(rank: 6, suit: .spades)],
                rank: .straight,
                tieBreakers: [6]
            ),
            hand2: Hand(
                cards: [Card(rank: 10, suit: .spades), Card(rank: 11, suit: .spades),
                       Card(rank: 12, suit: .spades), Card(rank: 13, suit: .spades),
                       Card(rank: 14, suit: .spades)],
                rank: .straightFlush,
                tieBreakers: [14]
            ),
            winner: 2,
            level: 1,
            explanation: "Royal Flush beats any Straight"
        )
    ]

    /// Returns a shuffled array of Level 1 hand pairs for a drill session
    static func getShuffledLevel1Pairs() -> [HandPair] {
        return level1Pairs.shuffled()
    }
}
