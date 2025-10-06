//
//  Hand.swift
//  Poker Trainer
//

import Foundation

enum HandRank: Int, Comparable, Codable {
    case highCard = 0
    case pair = 1
    case twoPair = 2
    case threeOfAKind = 3
    case straight = 4
    case flush = 5
    case fullHouse = 6
    case fourOfAKind = 7
    case straightFlush = 8

    static func < (lhs: HandRank, rhs: HandRank) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

struct Hand: Equatable, Codable {
    let cards: [Card]
    let rank: HandRank
    let tieBreakers: [Int] // for comparing same rank hands

    static func == (lhs: Hand, rhs: Hand) -> Bool {
        lhs.cards == rhs.cards && lhs.rank == rhs.rank && lhs.tieBreakers == rhs.tieBreakers
    }
}
