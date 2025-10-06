//
//  PotOddsController.swift
//  Poker Trainer
//

import Foundation

class PotOddsController {

    /// Calculates the required equity percentage to make a profitable call
    /// - Parameters:
    ///   - pot: Current pot size
    ///   - bet: Amount to call
    /// - Returns: Required equity as a decimal (e.g., 0.25 = 25%)
    func calculatePotOdds(pot: Int, bet: Int) -> Double {
        let totalPot = Double(pot + bet)
        return Double(bet) / totalPot
    }

    /// Determines if a call is profitable given pot odds and equity
    /// - Parameters:
    ///   - potOdds: Required equity percentage (from calculatePotOdds)
    ///   - equity: Actual equity percentage (chance to win)
    /// - Returns: True if call is profitable (equity >= potOdds)
    func isProfitableCall(potOdds: Double, equity: Double) -> Bool {
        return equity >= potOdds
    }
}
