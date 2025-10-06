//
//  HandComparisonControllerTests.swift
//  Poker TrainerTests
//

import Testing
@testable import Poker_Trainer

struct HandComparisonControllerTests {

    @Test func testTwoPairBeatsOnePair() async throws {
        let controller = HandComparisonController()

        let pair = Hand(
            cards: [
                Card(rank: 13, suit: .spades),
                Card(rank: 13, suit: .hearts)
            ],
            rank: .pair,
            tieBreakers: [13]
        )

        let twoPair = Hand(
            cards: [
                Card(rank: 13, suit: .spades),
                Card(rank: 13, suit: .diamonds),
                Card(rank: 8, suit: .hearts),
                Card(rank: 8, suit: .clubs)
            ],
            rank: .twoPair,
            tieBreakers: [13, 8]
        )

        let winner = controller.compareHands(hand1: pair, hand2: twoPair)
        #expect(winner == 2)
    }

    @Test func testFlushBeatsStraight() async throws {
        let controller = HandComparisonController()

        let straight = Hand(
            cards: [
                Card(rank: 9, suit: .spades),
                Card(rank: 10, suit: .hearts),
                Card(rank: 11, suit: .diamonds),
                Card(rank: 12, suit: .clubs),
                Card(rank: 13, suit: .spades)
            ],
            rank: .straight,
            tieBreakers: [13]
        )

        let flush = Hand(
            cards: [
                Card(rank: 2, suit: .hearts),
                Card(rank: 5, suit: .hearts),
                Card(rank: 7, suit: .hearts),
                Card(rank: 9, suit: .hearts),
                Card(rank: 13, suit: .hearts)
            ],
            rank: .flush,
            tieBreakers: [13, 9, 7, 5, 2]
        )

        let winner = controller.compareHands(hand1: straight, hand2: flush)
        #expect(winner == 2)
    }

    @Test func testThreeOfAKindBeatsTwoPair() async throws {
        let controller = HandComparisonController()

        let twoPair = Hand(
            cards: [
                Card(rank: 14, suit: .spades),
                Card(rank: 14, suit: .hearts),
                Card(rank: 13, suit: .diamonds),
                Card(rank: 13, suit: .clubs)
            ],
            rank: .twoPair,
            tieBreakers: [14, 13]
        )

        let trips = Hand(
            cards: [
                Card(rank: 9, suit: .spades),
                Card(rank: 9, suit: .hearts),
                Card(rank: 9, suit: .diamonds)
            ],
            rank: .threeOfAKind,
            tieBreakers: [9]
        )

        let winner = controller.compareHands(hand1: twoPair, hand2: trips)
        #expect(winner == 2)
    }

    @Test func testHigherRankWinsInSameHandType() async throws {
        let controller = HandComparisonController()

        let tripSevens = Hand(
            cards: [
                Card(rank: 7, suit: .clubs),
                Card(rank: 7, suit: .hearts),
                Card(rank: 7, suit: .spades)
            ],
            rank: .threeOfAKind,
            tieBreakers: [7]
        )

        let tripAces = Hand(
            cards: [
                Card(rank: 14, suit: .spades),
                Card(rank: 14, suit: .hearts),
                Card(rank: 14, suit: .diamonds)
            ],
            rank: .threeOfAKind,
            tieBreakers: [14]
        )

        let winner = controller.compareHands(hand1: tripSevens, hand2: tripAces)
        #expect(winner == 2)
    }

    @Test func testKickerBreaksTie() async throws {
        let controller = HandComparisonController()

        let pairAcesKingKicker = Hand(
            cards: [
                Card(rank: 14, suit: .spades),
                Card(rank: 14, suit: .hearts),
                Card(rank: 13, suit: .diamonds)
            ],
            rank: .pair,
            tieBreakers: [14, 13]
        )

        let pairAcesQueenKicker = Hand(
            cards: [
                Card(rank: 14, suit: .clubs),
                Card(rank: 14, suit: .diamonds),
                Card(rank: 12, suit: .spades)
            ],
            rank: .pair,
            tieBreakers: [14, 12]
        )

        let winner = controller.compareHands(hand1: pairAcesKingKicker, hand2: pairAcesQueenKicker)
        #expect(winner == 1)
    }
}
