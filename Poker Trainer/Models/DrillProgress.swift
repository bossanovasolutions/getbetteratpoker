//
//  DrillProgress.swift
//  Poker Trainer
//

import Foundation

enum LevelChange {
    case up, down, none
}

struct DrillProgress: Codable {
    var currentLevel: Int
    var recentAttempts: [Bool] // last 20
    var totalReps: Int

    init(currentLevel: Int = 1, recentAttempts: [Bool] = [], totalReps: Int = 0) {
        self.currentLevel = currentLevel
        self.recentAttempts = recentAttempts
        self.totalReps = totalReps
    }
}
