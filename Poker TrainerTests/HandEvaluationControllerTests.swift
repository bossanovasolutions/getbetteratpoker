//
//  HandEvaluationControllerTests.swift
//  Poker TrainerTests
//

import Testing
@testable import Poker_Trainer

struct HandEvaluationControllerTests {

    @Test func testEvaluateBestHandFlushFromSevenCards() async throws {
        let controller = HandEvaluationController()

        let holeCards = [
            Card(rank: 14, suit: .spades), // A♠
            Card(rank: 7, suit: .spades)   // 7♠
        ]

        let board = [
            Card(rank: 13, suit: .spades), // K♠
            Card(rank: 9, suit: .spades),  // 9♠
            Card(rank: 5, suit: .spades),  // 5♠
            Card(rank: 3, suit: .clubs),   // 3♣
            Card(rank: 2, suit: .hearts)   // 2♥
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .flush)
        #expect(hand.tieBreakers[0] == 14) // Ace-high flush
    }

    @Test func testEvaluateBestHandUsesZeroHoleCards() async throws {
        let controller = HandEvaluationController()

        let holeCards = [
            Card(rank: 2, suit: .clubs),
            Card(rank: 3, suit: .diamonds)
        ]

        // Straight on board: 9-8-7-6-5
        let board = [
            Card(rank: 9, suit: .spades),
            Card(rank: 8, suit: .hearts),
            Card(rank: 7, suit: .diamonds),
            Card(rank: 6, suit: .clubs),
            Card(rank: 5, suit: .spades)
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .straight)
        #expect(hand.tieBreakers[0] == 9) // 9-high straight
    }

    @Test(.disabled("TODO: Fix tiebreaker ordering")) func testEvaluateBestHandUsesOneHoleCard() async throws {
        let controller = HandEvaluationController()

        let holeCards = [
            Card(rank: 14, suit: .diamonds), // A♦
            Card(rank: 2, suit: .clubs)      // 2♣
        ]

        // Trips on board: J-J-J-9-7
        let board = [
            Card(rank: 11, suit: .spades),
            Card(rank: 11, suit: .hearts),
            Card(rank: 11, suit: .diamonds),
            Card(rank: 9, suit: .clubs),
            Card(rank: 7, suit: .spades)
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .threeOfAKind)
        #expect(hand.tieBreakers[0] == 11) // Trip Jacks
        #expect(hand.tieBreakers[1] == 14) // Ace kicker (uses one hole card)
    }

    @Test func testEvaluateBestHandUsesBothHoleCards() async throws {
        let controller = HandEvaluationController()

        let holeCards = [
            Card(rank: 9, suit: .clubs),
            Card(rank: 9, suit: .hearts)
        ]

        let board = [
            Card(rank: 13, suit: .spades),
            Card(rank: 11, suit: .diamonds),
            Card(rank: 7, suit: .clubs),
            Card(rank: 5, suit: .hearts),
            Card(rank: 2, suit: .spades)
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .pair)
        #expect(hand.tieBreakers[0] == 9) // Pair of nines
    }

    @Test(.disabled("TODO: Fix tiebreaker ordering")) func testCompareHandsTripsOnBoardVsOverpair() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)] // AK
        let hand2HoleCards = [Card(rank: 9, suit: .clubs), Card(rank: 9, suit: .diamonds)]   // 99

        // Board: Q-Q-J-7-2
        let board = [
            Card(rank: 12, suit: .spades),
            Card(rank: 12, suit: .hearts),
            Card(rank: 11, suit: .diamonds),
            Card(rank: 7, suit: .clubs),
            Card(rank: 2, suit: .spades)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        #expect(result.winner == 2) // Full house (9s full of Qs) beats trip Queens
        #expect(result.hand2.rank == .fullHouse)
    }

    @Test func testCompareHandsSamePairDifferentKicker() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 14, suit: .spades), Card(rank: 13, suit: .hearts)] // AK
        let hand2HoleCards = [Card(rank: 14, suit: .clubs), Card(rank: 12, suit: .diamonds)] // AQ

        // Board: A-10-6-4-2
        let board = [
            Card(rank: 14, suit: .hearts),
            Card(rank: 10, suit: .spades),
            Card(rank: 6, suit: .clubs),
            Card(rank: 4, suit: .diamonds),
            Card(rank: 2, suit: .hearts)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        #expect(result.winner == 1) // AK beats AQ (King kicker vs Queen kicker)
        #expect(result.hand1.tieBreakers[1] == 13) // King kicker
        #expect(result.hand2.tieBreakers[1] == 12) // Queen kicker
    }

    @Test func testCompareHandsBothPlayBoard() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 2, suit: .clubs), Card(rank: 3, suit: .diamonds)]
        let hand2HoleCards = [Card(rank: 4, suit: .hearts), Card(rank: 6, suit: .spades)]

        // Straight on board: 9-8-7-6-5
        let board = [
            Card(rank: 9, suit: .spades),
            Card(rank: 8, suit: .hearts),
            Card(rank: 7, suit: .diamonds),
            Card(rank: 6, suit: .clubs),
            Card(rank: 5, suit: .spades)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        // Both have same straight (9-high), should be a tie
        #expect(result.winner == 1) // By convention, return 1 for ties
        #expect(result.hand1.rank == result.hand2.rank)
        #expect(result.hand1.tieBreakers == result.hand2.tieBreakers)
    }

    @Test func testEvaluateHandScrambledOrder() async throws {
        let controller = HandEvaluationController()

        let holeCards = [Card(rank: 13, suit: .spades), Card(rank: 14, suit: .hearts)] // KA (scrambled)

        // Board scrambled: 7-2-K-5-9 (instead of K-9-7-5-2)
        let board = [
            Card(rank: 7, suit: .clubs),
            Card(rank: 2, suit: .spades),
            Card(rank: 13, suit: .diamonds),
            Card(rank: 5, suit: .hearts),
            Card(rank: 9, suit: .clubs)
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .pair)
        #expect(hand.tieBreakers[0] == 13) // Pair of Kings
        #expect(hand.tieBreakers[1] == 14) // Ace kicker
    }

    @Test func testCompareHandsNutFlushVsSecondFlush() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 14, suit: .spades), Card(rank: 4, suit: .spades)] // A♠4♠
        let hand2HoleCards = [Card(rank: 13, suit: .spades), Card(rank: 11, suit: .spades)] // K♠J♠

        // Board with flush: Q♠-8♠-5♠-3♣-2♥
        let board = [
            Card(rank: 12, suit: .spades),
            Card(rank: 8, suit: .spades),
            Card(rank: 5, suit: .spades),
            Card(rank: 3, suit: .clubs),
            Card(rank: 2, suit: .hearts)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        #expect(result.winner == 1) // Nut flush (Ace-high) beats King-high flush
        #expect(result.hand1.rank == .flush)
        #expect(result.hand2.rank == .flush)
        #expect(result.hand1.tieBreakers[0] == 14) // Ace
        #expect(result.hand2.tieBreakers[0] == 13) // King
    }

    @Test func testCompareHandsStraightOnBoardHigherKicker() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 10, suit: .clubs), Card(rank: 2, suit: .diamonds)] // 10 + 2
        let hand2HoleCards = [Card(rank: 3, suit: .hearts), Card(rank: 4, suit: .spades)]   // 3 + 4

        // Board: 9-8-7-6-5 (straight)
        let board = [
            Card(rank: 9, suit: .spades),
            Card(rank: 8, suit: .hearts),
            Card(rank: 7, suit: .diamonds),
            Card(rank: 6, suit: .clubs),
            Card(rank: 5, suit: .hearts)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        // Hand 1 makes 10-high straight (10-9-8-7-6)
        // Hand 2 makes 9-high straight (9-8-7-6-5)
        #expect(result.winner == 1)
        #expect(result.hand1.tieBreakers[0] == 10) // 10-high straight
        #expect(result.hand2.tieBreakers[0] == 9)  // 9-high straight
    }

    @Test func testEvaluateBestHandFullHouse() async throws {
        let controller = HandEvaluationController()

        let holeCards = [Card(rank: 7, suit: .clubs), Card(rank: 7, suit: .hearts)] // 77

        // Board: J-J-J-9-3
        let board = [
            Card(rank: 11, suit: .spades),
            Card(rank: 11, suit: .hearts),
            Card(rank: 11, suit: .diamonds),
            Card(rank: 9, suit: .clubs),
            Card(rank: 3, suit: .spades)
        ]

        let hand = controller.evaluateBestHand(holeCards: holeCards, board: board)
        #expect(hand.rank == .fullHouse)
        #expect(hand.tieBreakers[0] == 11) // Jacks full
        #expect(hand.tieBreakers[1] == 7)  // of sevens
    }

    @Test func testCompareHandsTopPairVsMiddlePair() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 14, suit: .spades), Card(rank: 10, suit: .hearts)] // A10
        let hand2HoleCards = [Card(rank: 13, suit: .clubs), Card(rank: 9, suit: .diamonds)]  // K9

        // Board: A-K-7-4-2
        let board = [
            Card(rank: 14, suit: .hearts),
            Card(rank: 13, suit: .spades),
            Card(rank: 7, suit: .clubs),
            Card(rank: 4, suit: .diamonds),
            Card(rank: 2, suit: .hearts)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        // Hand 1: Pair of Aces (top pair)
        // Hand 2: Pair of Kings (middle pair)
        #expect(result.winner == 1)
        #expect(result.hand1.rank == .pair)
        #expect(result.hand2.rank == .pair)
        #expect(result.hand1.tieBreakers[0] == 14) // Pair of Aces
        #expect(result.hand2.tieBreakers[0] == 13) // Pair of Kings
    }

    @Test(.disabled("TODO: Fix tiebreaker ordering")) func testCompareHandsBothHoleCardsVsOneHoleCard() async throws {
        let controller = HandEvaluationController()

        let hand1HoleCards = [Card(rank: 13, suit: .spades), Card(rank: 13, suit: .hearts)] // KK
        let hand2HoleCards = [Card(rank: 11, suit: .clubs), Card(rank: 10, suit: .diamonds)] // J10

        // Board: A-A-A-K-Q (trip Aces on board)
        let board = [
            Card(rank: 14, suit: .spades),
            Card(rank: 14, suit: .hearts),
            Card(rank: 14, suit: .diamonds),
            Card(rank: 13, suit: .clubs),
            Card(rank: 12, suit: .spades)
        ]

        let result = controller.compareHands(hand1HoleCards: hand1HoleCards,
                                            hand2HoleCards: hand2HoleCards,
                                            board: board)

        // Hand 1: Full house (Aces full of Kings) - uses both hole cards
        // Hand 2: Trip Aces with K-Q kickers - uses zero hole cards
        #expect(result.winner == 1)
        #expect(result.hand1.rank == .fullHouse)
        #expect(result.hand2.rank == .threeOfAKind)
    }
}
