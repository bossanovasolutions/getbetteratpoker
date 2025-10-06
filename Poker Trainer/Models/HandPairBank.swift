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

    static let level2Pairs: [HandPair] = [
        // Scenario 1: Flush vs Flush (both use both hole cards)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 4, suit: .spades), Card(rank: 12, suit: .spades), Card(rank: 8, suit: .spades), Card(rank: 5, suit: .spades)], rank: .flush, tieBreakers: [14, 12, 8, 5, 4]),
            hand2: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 11, suit: .spades), Card(rank: 12, suit: .spades), Card(rank: 8, suit: .spades), Card(rank: 5, suit: .spades)], rank: .flush, tieBreakers: [13, 12, 11, 8, 5]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 4, suit: .spades)],
            hand2HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 11, suit: .spades)],
            board: [Card(rank: 12, suit: .spades), Card(rank: 8, suit: .spades), Card(rank: 5, suit: .spades), Card(rank: 3, suit: .clubs), Card(rank: 2, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "Nut flush (A-high) beats K-high flush"
        ),

        // Scenario 2: Straight vs Straight (10-high vs 9-high)
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs)], rank: .straight, tieBreakers: [10]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .hearts)], rank: .straight, tieBreakers: [9]),
            hand1HoleCards: [Card(rank: 10, suit: .clubs), Card(rank: 2, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 3, suit: .hearts), Card(rank: 4, suit: .spades)],
            board: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "10-high straight beats 9-high straight (one hole card plays)"
        ),

        // Scenario 3: Trips on board - Full house vs Trips (both hole cards vs zero)
        HandPair(
            hand1: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 9, suit: .hearts)], rank: .fullHouse, tieBreakers: [11, 9]),
            hand2: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 12, suit: .spades)], rank: .threeOfAKind, tieBreakers: [11, 13, 12]),
            hand1HoleCards: [Card(rank: 9, suit: .clubs), Card(rank: 9, suit: .hearts)],
            hand2HoleCards: [Card(rank: 7, suit: .clubs), Card(rank: 6, suit: .diamonds)],
            board: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 12, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Full house (Jacks full of 9s) beats trip Jacks - uses both hole cards"
        ),

        // Scenario 4: Top pair vs Middle pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 7, suit: .clubs)], rank: .pair, tieBreakers: [14, 13, 10, 7]),
            hand2: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 10, suit: .hearts), Card(rank: 9, suit: .diamonds)], rank: .pair, tieBreakers: [13, 14, 10, 9]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 10, suit: .hearts)],
            hand2HoleCards: [Card(rank: 13, suit: .clubs), Card(rank: 9, suit: .diamonds)],
            board: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 7, suit: .clubs), Card(rank: 4, suit: .diamonds), Card(rank: 2, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "Top pair (Aces) beats middle pair (Kings)"
        ),

        // Scenario 5: Same pair, better kicker
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts), Card(rank: 10, suit: .spades), Card(rank: 6, suit: .clubs)], rank: .pair, tieBreakers: [14, 13, 10, 6]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .clubs), Card(rank: 12, suit: .diamonds), Card(rank: 10, suit: .spades), Card(rank: 6, suit: .clubs)], rank: .pair, tieBreakers: [14, 12, 10, 6]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 12, suit: .diamonds)],
            board: [Card(rank: 14, suit: .hearts), Card(rank: 10, suit: .spades), Card(rank: 6, suit: .clubs), Card(rank: 4, suit: .diamonds), Card(rank: 2, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "AK beats AQ (King kicker vs Queen kicker)"
        ),

        // Scenario 6: Overpair vs Top pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [13, 11, 9, 7]),
            hand2: Hand(cards: [Card(rank: 11, suit: .diamonds), Card(rank: 11, suit: .clubs), Card(rank: 13, suit: .hearts), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [11, 13, 9, 7]),
            hand1HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 11, suit: .clubs), Card(rank: 10, suit: .diamonds)],
            board: [Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades), Card(rank: 5, suit: .hearts), Card(rank: 2, suit: .clubs)],
            winner: 1,
            level: 2,
            explanation: "Overpair (Kings) beats top pair (Jacks)"
        ),

        // Scenario 7: Both play the board (straight on board - tie)
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand1HoleCards: [Card(rank: 2, suit: .clubs), Card(rank: 3, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 4, suit: .hearts), Card(rank: 6, suit: .spades)],
            board: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Tie - both play the board (uses zero hole cards)"
        ),

        // Scenario 8: Pocket pair makes full house vs trips on board
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)], rank: .fullHouse, tieBreakers: [14, 13]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 12, suit: .spades)], rank: .threeOfAKind, tieBreakers: [14, 13, 12]),
            hand1HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 11, suit: .clubs), Card(rank: 10, suit: .diamonds)],
            board: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 12, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Full house (Aces full of Kings) beats trip Aces"
        ),

        // Scenario 9: Two pair on board - better kicker
        HandPair(
            hand1: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .twoPair, tieBreakers: [11, 8, 14]),
            hand2: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 13, suit: .hearts)], rank: .twoPair, tieBreakers: [11, 8, 13]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 2, suit: .clubs)],
            hand2HoleCards: [Card(rank: 13, suit: .hearts), Card(rank: 3, suit: .diamonds)],
            board: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 5, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Jacks and 8s with Ace kicker beats Jacks and 8s with King kicker"
        ),

        // Scenario 10: Pocket pair vs underpair
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 7, suit: .diamonds)], rank: .pair, tieBreakers: [10, 14, 13, 7]),
            hand2: Hand(cards: [Card(rank: 8, suit: .clubs), Card(rank: 8, suit: .diamonds), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 7, suit: .diamonds)], rank: .pair, tieBreakers: [8, 14, 13, 7]),
            hand1HoleCards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts)],
            hand2HoleCards: [Card(rank: 8, suit: .clubs), Card(rank: 8, suit: .diamonds)],
            board: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 7, suit: .diamonds), Card(rank: 5, suit: .hearts), Card(rank: 2, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Pocket tens beat pocket eights (both use both hole cards)"
        ),

        // Scenario 11: Set vs Two pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts), Card(rank: 9, suit: .diamonds), Card(rank: 14, suit: .clubs), Card(rank: 13, suit: .spades)], rank: .threeOfAKind, tieBreakers: [9, 14, 13]),
            hand2: Hand(cards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 13, suit: .diamonds), Card(rank: 9, suit: .spades)], rank: .twoPair, tieBreakers: [14, 13, 9]),
            hand1HoleCards: [Card(rank: 9, suit: .hearts), Card(rank: 9, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds)],
            board: [Card(rank: 14, suit: .clubs), Card(rank: 13, suit: .spades), Card(rank: 9, suit: .spades), Card(rank: 7, suit: .clubs), Card(rank: 2, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "Set of 9s beats two pair (Aces and Kings)"
        ),

        // Scenario 12: Flush draw misses vs pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .highCard, tieBreakers: [14, 13, 11, 9, 7]),
            hand2: Hand(cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts), Card(rank: 14, suit: .clubs), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs)], rank: .pair, tieBreakers: [7, 14, 11, 9]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts)],
            board: [Card(rank: 14, suit: .clubs), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 5, suit: .diamonds), Card(rank: 2, suit: .clubs)],
            winner: 2,
            level: 2,
            explanation: "Pair of 7s beats Ace high"
        ),

        // Scenario 13: Trips with better kicker (one hole card plays)
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .diamonds), Card(rank: 14, suit: .clubs), Card(rank: 13, suit: .spades)], rank: .threeOfAKind, tieBreakers: [10, 14, 13]),
            hand2: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 12, suit: .hearts)], rank: .threeOfAKind, tieBreakers: [10, 13, 12]),
            hand1HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 9, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 12, suit: .hearts), Card(rank: 8, suit: .clubs)],
            board: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 7, suit: .clubs)],
            winner: 1,
            level: 2,
            explanation: "Trip tens with Ace kicker beats trip tens with Queen kicker"
        ),

        // Scenario 14: Backdoor flush vs top pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .hearts), Card(rank: 2, suit: .hearts)], rank: .flush, tieBreakers: [14, 13, 9, 7, 2]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .hearts)], rank: .pair, tieBreakers: [14, 13, 9, 7]),
            hand1HoleCards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .clubs)],
            board: [Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .hearts), Card(rank: 2, suit: .hearts), Card(rank: 5, suit: .diamonds), Card(rank: 3, suit: .clubs)],
            winner: 1,
            level: 2,
            explanation: "Ace-high flush beats pair of Aces"
        ),

        // Scenario 15: Counterfeited two pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 11, suit: .spades)], rank: .twoPair, tieBreakers: [14, 13, 11]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 10, suit: .hearts)], rank: .twoPair, tieBreakers: [14, 13, 10]),
            hand1HoleCards: [Card(rank: 11, suit: .spades), Card(rank: 9, suit: .clubs)],
            hand2HoleCards: [Card(rank: 10, suit: .hearts), Card(rank: 8, suit: .diamonds)],
            board: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 5, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Aces and Kings with Jack kicker beats Aces and Kings with 10 kicker"
        ),

        // Scenario 16: Wheel straight vs pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 5, suit: .spades), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds), Card(rank: 2, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .straight, tieBreakers: [5]),
            hand2: Hand(cards: [Card(rank: 5, suit: .spades), Card(rank: 5, suit: .hearts), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds), Card(rank: 2, suit: .clubs)], rank: .pair, tieBreakers: [5, 4, 3, 2]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 5, suit: .hearts), Card(rank: 6, suit: .clubs)],
            board: [Card(rank: 5, suit: .spades), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds), Card(rank: 2, suit: .clubs), Card(rank: 7, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Wheel straight (A-2-3-4-5) beats pair of 5s"
        ),

        // Scenario 17: Rivered straight beats two pair
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 7, suit: .clubs), Card(rank: 6, suit: .clubs)], rank: .twoPair, tieBreakers: [9, 7, 6]),
            hand1HoleCards: [Card(rank: 8, suit: .hearts), Card(rank: 5, suit: .spades)],
            hand2HoleCards: [Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .clubs)],
            board: [Card(rank: 9, suit: .spades), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds)],
            winner: 1,
            level: 2,
            explanation: "Straight beats two pair"
        ),

        // Scenario 18: Quads on board - kicker plays
        HandPair(
            hand1: Hand(cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .fourOfAKind, tieBreakers: [8, 14]),
            hand2: Hand(cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 13, suit: .hearts)], rank: .fourOfAKind, tieBreakers: [8, 13]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 3, suit: .clubs)],
            hand2HoleCards: [Card(rank: 13, suit: .hearts), Card(rank: 2, suit: .diamonds)],
            board: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 7, suit: .spades)],
            winner: 1,
            level: 2,
            explanation: "Quad 8s with Ace kicker beats quad 8s with King kicker"
        ),

        // Scenario 19: Flopped set vs overpair
        HandPair(
            hand1: Hand(cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 12, suit: .clubs), Card(rank: 9, suit: .spades)], rank: .threeOfAKind, tieBreakers: [7, 12, 9]),
            hand2: Hand(cards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 12, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [14, 12, 9, 7]),
            hand1HoleCards: [Card(rank: 7, suit: .hearts), Card(rank: 7, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts)],
            board: [Card(rank: 12, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 7, suit: .spades), Card(rank: 5, suit: .diamonds), Card(rank: 2, suit: .clubs)],
            winner: 1,
            level: 2,
            explanation: "Set of 7s beats overpair (Aces)"
        ),

        // Scenario 20: Nut flush vs second nut flush
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .diamonds), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .diamonds), Card(rank: 6, suit: .diamonds), Card(rank: 3, suit: .diamonds)], rank: .flush, tieBreakers: [14, 11, 9, 6, 3]),
            hand2: Hand(cards: [Card(rank: 13, suit: .diamonds), Card(rank: 12, suit: .diamonds), Card(rank: 9, suit: .diamonds), Card(rank: 6, suit: .diamonds), Card(rank: 3, suit: .diamonds)], rank: .flush, tieBreakers: [13, 12, 9, 6, 3]),
            hand1HoleCards: [Card(rank: 14, suit: .diamonds), Card(rank: 11, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 13, suit: .diamonds), Card(rank: 12, suit: .diamonds)],
            board: [Card(rank: 9, suit: .diamonds), Card(rank: 6, suit: .diamonds), Card(rank: 3, suit: .diamonds), Card(rank: 10, suit: .spades), Card(rank: 5, suit: .hearts)],
            winner: 1,
            level: 2,
            explanation: "Nut flush (Ace-high) beats King-high flush"
        )
    ]

    /// Returns a shuffled array of Level 2 hand pairs for a drill session
    static func getShuffledLevel2Pairs() -> [HandPair] {
        return level2Pairs.shuffled()
    }

    static let level3Pairs: [HandPair] = [
        // Scenario 1: Flush vs Flush (board scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 4, suit: .spades), Card(rank: 12, suit: .spades), Card(rank: 8, suit: .spades), Card(rank: 5, suit: .spades)], rank: .flush, tieBreakers: [14, 12, 8, 5, 4]),
            hand2: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 11, suit: .spades), Card(rank: 12, suit: .spades), Card(rank: 8, suit: .spades), Card(rank: 5, suit: .spades)], rank: .flush, tieBreakers: [13, 12, 11, 8, 5]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 4, suit: .spades)],
            hand2HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 11, suit: .spades)],
            board: [Card(rank: 3, suit: .clubs), Card(rank: 8, suit: .spades), Card(rank: 2, suit: .hearts), Card(rank: 12, suit: .spades), Card(rank: 5, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Nut flush (A-high) beats K-high flush"
        ),

        // Scenario 2: Straight vs Straight (board scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs)], rank: .straight, tieBreakers: [10]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .hearts)], rank: .straight, tieBreakers: [9]),
            hand1HoleCards: [Card(rank: 10, suit: .clubs), Card(rank: 2, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 3, suit: .hearts), Card(rank: 4, suit: .spades)],
            board: [Card(rank: 7, suit: .diamonds), Card(rank: 5, suit: .hearts), Card(rank: 9, suit: .spades), Card(rank: 6, suit: .clubs), Card(rank: 8, suit: .hearts)],
            winner: 1,
            level: 3,
            explanation: "10-high straight beats 9-high straight (one hole card plays)"
        ),

        // Scenario 3: Trips on board scrambled - Full house vs Trips
        HandPair(
            hand1: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 9, suit: .hearts)], rank: .fullHouse, tieBreakers: [11, 9]),
            hand2: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 12, suit: .spades)], rank: .threeOfAKind, tieBreakers: [11, 13, 12]),
            hand1HoleCards: [Card(rank: 9, suit: .clubs), Card(rank: 9, suit: .hearts)],
            hand2HoleCards: [Card(rank: 7, suit: .clubs), Card(rank: 6, suit: .diamonds)],
            board: [Card(rank: 12, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 11, suit: .spades), Card(rank: 11, suit: .diamonds)],
            winner: 1,
            level: 3,
            explanation: "Full house (Jacks full of 9s) beats trip Jacks - uses both hole cards"
        ),

        // Scenario 4: Top pair vs Middle pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 7, suit: .clubs)], rank: .pair, tieBreakers: [14, 13, 10, 7]),
            hand2: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 10, suit: .hearts), Card(rank: 9, suit: .diamonds)], rank: .pair, tieBreakers: [13, 14, 10, 9]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 10, suit: .hearts)],
            hand2HoleCards: [Card(rank: 13, suit: .clubs), Card(rank: 9, suit: .diamonds)],
            board: [Card(rank: 4, suit: .diamonds), Card(rank: 14, suit: .hearts), Card(rank: 2, suit: .hearts), Card(rank: 7, suit: .clubs), Card(rank: 13, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Top pair (Aces) beats middle pair (Kings)"
        ),

        // Scenario 5: Same pair, better kicker (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts), Card(rank: 10, suit: .spades), Card(rank: 6, suit: .clubs)], rank: .pair, tieBreakers: [14, 13, 10, 6]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .clubs), Card(rank: 12, suit: .diamonds), Card(rank: 10, suit: .spades), Card(rank: 6, suit: .clubs)], rank: .pair, tieBreakers: [14, 12, 10, 6]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 12, suit: .diamonds)],
            board: [Card(rank: 6, suit: .clubs), Card(rank: 2, suit: .hearts), Card(rank: 10, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 4, suit: .diamonds)],
            winner: 1,
            level: 3,
            explanation: "AK beats AQ (King kicker vs Queen kicker)"
        ),

        // Scenario 6: Overpair vs Top pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [13, 11, 9, 7]),
            hand2: Hand(cards: [Card(rank: 11, suit: .diamonds), Card(rank: 11, suit: .clubs), Card(rank: 13, suit: .hearts), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [11, 13, 9, 7]),
            hand1HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 11, suit: .clubs), Card(rank: 10, suit: .diamonds)],
            board: [Card(rank: 2, suit: .clubs), Card(rank: 9, suit: .clubs), Card(rank: 11, suit: .diamonds), Card(rank: 5, suit: .hearts), Card(rank: 7, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Overpair (Kings) beats top pair (Jacks)"
        ),

        // Scenario 7: Both play the board (scrambled - tie)
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand1HoleCards: [Card(rank: 2, suit: .clubs), Card(rank: 3, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 4, suit: .hearts), Card(rank: 6, suit: .spades)],
            board: [Card(rank: 6, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 5, suit: .spades), Card(rank: 7, suit: .diamonds), Card(rank: 8, suit: .hearts)],
            winner: 1,
            level: 3,
            explanation: "Tie - both play the board (uses zero hole cards)"
        ),

        // Scenario 8: Pocket pair makes full house (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)], rank: .fullHouse, tieBreakers: [14, 13]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 14, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 12, suit: .spades)], rank: .threeOfAKind, tieBreakers: [14, 13, 12]),
            hand1HoleCards: [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 11, suit: .clubs), Card(rank: 10, suit: .diamonds)],
            board: [Card(rank: 13, suit: .clubs), Card(rank: 14, suit: .diamonds), Card(rank: 14, suit: .hearts), Card(rank: 12, suit: .spades), Card(rank: 14, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Full house (Aces full of Kings) beats trip Aces"
        ),

        // Scenario 9: Two pair on board - better kicker (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .twoPair, tieBreakers: [11, 8, 14]),
            hand2: Hand(cards: [Card(rank: 11, suit: .spades), Card(rank: 11, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 13, suit: .hearts)], rank: .twoPair, tieBreakers: [11, 8, 13]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 2, suit: .clubs)],
            hand2HoleCards: [Card(rank: 13, suit: .hearts), Card(rank: 3, suit: .diamonds)],
            board: [Card(rank: 8, suit: .clubs), Card(rank: 11, suit: .hearts), Card(rank: 5, suit: .spades), Card(rank: 8, suit: .diamonds), Card(rank: 11, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Jacks and 8s with Ace kicker beats Jacks and 8s with King kicker"
        ),

        // Scenario 10: Pocket pair vs underpair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 7, suit: .diamonds)], rank: .pair, tieBreakers: [10, 14, 13, 7]),
            hand2: Hand(cards: [Card(rank: 8, suit: .clubs), Card(rank: 8, suit: .diamonds), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 7, suit: .diamonds)], rank: .pair, tieBreakers: [8, 14, 13, 7]),
            hand1HoleCards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts)],
            hand2HoleCards: [Card(rank: 8, suit: .clubs), Card(rank: 8, suit: .diamonds)],
            board: [Card(rank: 7, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 2, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 5, suit: .hearts)],
            winner: 1,
            level: 3,
            explanation: "Pocket tens beat pocket eights (both use both hole cards)"
        ),

        // Scenario 11: Set vs Two pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts), Card(rank: 9, suit: .diamonds), Card(rank: 14, suit: .clubs), Card(rank: 13, suit: .spades)], rank: .threeOfAKind, tieBreakers: [9, 14, 13]),
            hand2: Hand(cards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 13, suit: .diamonds), Card(rank: 9, suit: .spades)], rank: .twoPair, tieBreakers: [14, 13, 9]),
            hand1HoleCards: [Card(rank: 9, suit: .hearts), Card(rank: 9, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds)],
            board: [Card(rank: 2, suit: .hearts), Card(rank: 13, suit: .spades), Card(rank: 9, suit: .spades), Card(rank: 7, suit: .clubs), Card(rank: 14, suit: .clubs)],
            winner: 1,
            level: 3,
            explanation: "Set of 9s beats two pair (Aces and Kings)"
        ),

        // Scenario 12: Ace high vs pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs), Card(rank: 7, suit: .spades)], rank: .highCard, tieBreakers: [14, 13, 11, 9, 7]),
            hand2: Hand(cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts), Card(rank: 14, suit: .clubs), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .clubs)], rank: .pair, tieBreakers: [7, 14, 11, 9]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts)],
            board: [Card(rank: 11, suit: .diamonds), Card(rank: 2, suit: .clubs), Card(rank: 9, suit: .clubs), Card(rank: 5, suit: .diamonds), Card(rank: 14, suit: .clubs)],
            winner: 2,
            level: 3,
            explanation: "Pair of 7s beats Ace high"
        ),

        // Scenario 13: Trips with better kicker (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .diamonds), Card(rank: 14, suit: .clubs), Card(rank: 13, suit: .spades)], rank: .threeOfAKind, tieBreakers: [10, 14, 13]),
            hand2: Hand(cards: [Card(rank: 10, suit: .spades), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 12, suit: .hearts)], rank: .threeOfAKind, tieBreakers: [10, 13, 12]),
            hand1HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 9, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 12, suit: .hearts), Card(rank: 8, suit: .clubs)],
            board: [Card(rank: 10, suit: .diamonds), Card(rank: 13, suit: .spades), Card(rank: 7, suit: .clubs), Card(rank: 10, suit: .hearts), Card(rank: 10, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Trip tens with Ace kicker beats trip tens with Queen kicker"
        ),

        // Scenario 14: Backdoor flush vs top pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .hearts), Card(rank: 2, suit: .hearts)], rank: .flush, tieBreakers: [14, 13, 9, 7, 2]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .clubs), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .hearts)], rank: .pair, tieBreakers: [14, 13, 9, 7]),
            hand1HoleCards: [Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .clubs)],
            board: [Card(rank: 3, suit: .clubs), Card(rank: 9, suit: .hearts), Card(rank: 2, suit: .hearts), Card(rank: 5, suit: .diamonds), Card(rank: 7, suit: .hearts)],
            winner: 1,
            level: 3,
            explanation: "Ace-high flush beats pair of Aces"
        ),

        // Scenario 15: Counterfeited two pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 11, suit: .spades)], rank: .twoPair, tieBreakers: [14, 13, 11]),
            hand2: Hand(cards: [Card(rank: 14, suit: .spades), Card(rank: 14, suit: .hearts), Card(rank: 13, suit: .diamonds), Card(rank: 13, suit: .clubs), Card(rank: 10, suit: .hearts)], rank: .twoPair, tieBreakers: [14, 13, 10]),
            hand1HoleCards: [Card(rank: 11, suit: .spades), Card(rank: 9, suit: .clubs)],
            hand2HoleCards: [Card(rank: 10, suit: .hearts), Card(rank: 8, suit: .diamonds)],
            board: [Card(rank: 13, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 5, suit: .spades), Card(rank: 13, suit: .diamonds), Card(rank: 14, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Aces and Kings with Jack kicker beats Aces and Kings with 10 kicker"
        ),

        // Scenario 16: Wheel straight vs pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 5, suit: .spades), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds), Card(rank: 2, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .straight, tieBreakers: [5]),
            hand2: Hand(cards: [Card(rank: 5, suit: .spades), Card(rank: 5, suit: .hearts), Card(rank: 4, suit: .hearts), Card(rank: 3, suit: .diamonds), Card(rank: 2, suit: .clubs)], rank: .pair, tieBreakers: [5, 4, 3, 2]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)],
            hand2HoleCards: [Card(rank: 5, suit: .hearts), Card(rank: 6, suit: .clubs)],
            board: [Card(rank: 3, suit: .diamonds), Card(rank: 7, suit: .spades), Card(rank: 4, suit: .hearts), Card(rank: 2, suit: .clubs), Card(rank: 5, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Wheel straight (A-2-3-4-5) beats pair of 5s"
        ),

        // Scenario 17: Rivered straight beats two pair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 6, suit: .clubs), Card(rank: 5, suit: .spades)], rank: .straight, tieBreakers: [9]),
            hand2: Hand(cards: [Card(rank: 9, suit: .spades), Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 7, suit: .clubs), Card(rank: 6, suit: .clubs)], rank: .twoPair, tieBreakers: [9, 7, 6]),
            hand1HoleCards: [Card(rank: 8, suit: .hearts), Card(rank: 5, suit: .spades)],
            hand2HoleCards: [Card(rank: 9, suit: .hearts), Card(rank: 7, suit: .clubs)],
            board: [Card(rank: 6, suit: .clubs), Card(rank: 3, suit: .diamonds), Card(rank: 7, suit: .diamonds), Card(rank: 9, suit: .spades), Card(rank: 4, suit: .hearts)],
            winner: 1,
            level: 3,
            explanation: "Straight beats two pair"
        ),

        // Scenario 18: Quads on board - kicker plays (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 14, suit: .spades)], rank: .fourOfAKind, tieBreakers: [8, 14]),
            hand2: Hand(cards: [Card(rank: 8, suit: .spades), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .diamonds), Card(rank: 8, suit: .clubs), Card(rank: 13, suit: .hearts)], rank: .fourOfAKind, tieBreakers: [8, 13]),
            hand1HoleCards: [Card(rank: 14, suit: .spades), Card(rank: 3, suit: .clubs)],
            hand2HoleCards: [Card(rank: 13, suit: .hearts), Card(rank: 2, suit: .diamonds)],
            board: [Card(rank: 8, suit: .diamonds), Card(rank: 7, suit: .spades), Card(rank: 8, suit: .clubs), Card(rank: 8, suit: .hearts), Card(rank: 8, suit: .spades)],
            winner: 1,
            level: 3,
            explanation: "Quad 8s with Ace kicker beats quad 8s with King kicker"
        ),

        // Scenario 19: Flopped set vs overpair (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 7, suit: .spades), Card(rank: 7, suit: .hearts), Card(rank: 7, suit: .diamonds), Card(rank: 12, suit: .clubs), Card(rank: 9, suit: .spades)], rank: .threeOfAKind, tieBreakers: [7, 12, 9]),
            hand2: Hand(cards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts), Card(rank: 12, suit: .clubs), Card(rank: 9, suit: .spades), Card(rank: 7, suit: .spades)], rank: .pair, tieBreakers: [14, 12, 9, 7]),
            hand1HoleCards: [Card(rank: 7, suit: .hearts), Card(rank: 7, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 14, suit: .clubs), Card(rank: 14, suit: .hearts)],
            board: [Card(rank: 2, suit: .clubs), Card(rank: 7, suit: .spades), Card(rank: 9, suit: .spades), Card(rank: 5, suit: .diamonds), Card(rank: 12, suit: .clubs)],
            winner: 1,
            level: 3,
            explanation: "Set of 7s beats overpair (Aces)"
        ),

        // Scenario 20: Nut flush vs second nut flush (scrambled)
        HandPair(
            hand1: Hand(cards: [Card(rank: 14, suit: .diamonds), Card(rank: 11, suit: .diamonds), Card(rank: 9, suit: .diamonds), Card(rank: 6, suit: .diamonds), Card(rank: 3, suit: .diamonds)], rank: .flush, tieBreakers: [14, 11, 9, 6, 3]),
            hand2: Hand(cards: [Card(rank: 13, suit: .diamonds), Card(rank: 12, suit: .diamonds), Card(rank: 9, suit: .diamonds), Card(rank: 6, suit: .diamonds), Card(rank: 3, suit: .diamonds)], rank: .flush, tieBreakers: [13, 12, 9, 6, 3]),
            hand1HoleCards: [Card(rank: 14, suit: .diamonds), Card(rank: 11, suit: .diamonds)],
            hand2HoleCards: [Card(rank: 13, suit: .diamonds), Card(rank: 12, suit: .diamonds)],
            board: [Card(rank: 6, suit: .diamonds), Card(rank: 10, suit: .spades), Card(rank: 3, suit: .diamonds), Card(rank: 5, suit: .hearts), Card(rank: 9, suit: .diamonds)],
            winner: 1,
            level: 3,
            explanation: "Nut flush (Ace-high) beats King-high flush"
        )
    ]

    /// Returns a shuffled array of Level 3 hand pairs for a drill session
    static func getShuffledLevel3Pairs() -> [HandPair] {
        return level3Pairs.shuffled()
    }
}
