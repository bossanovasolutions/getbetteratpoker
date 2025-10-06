//
//  Card.swift
//  Poker Trainer
//

import SwiftUI

enum Suit: String, CaseIterable, Codable {
    case spades = "♠"
    case hearts = "♥"
    case diamonds = "♦"
    case clubs = "♣"

    var color: Color {
        switch self {
        case .spades: return Color.black
        case .hearts: return Color(hex: "FF0000")
        case .diamonds: return Color(hex: "0066FF")
        case .clubs: return Color(hex: "00AA00")
        }
    }
}

struct Card: Equatable, Codable {
    let rank: Int // 2-14 (Jack=11, Queen=12, King=13, Ace=14)
    let suit: Suit

    var rankSymbol: String {
        switch rank {
        case 11: return "J"
        case 12: return "Q"
        case 13: return "K"
        case 14: return "A"
        default: return "\(rank)"
        }
    }
}
