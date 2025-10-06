//
//  StorageController.swift
//  Poker Trainer
//

import Foundation

class StorageController {
    private let store = NSUbiquitousKeyValueStore.default

    // Keys for iCloud storage
    private let handRecognitionLevelKey = "handRecognitionLevel"
    private let handRecognitionAttemptsKey = "handRecognitionAttempts"
    private let handRecognitionTotalRepsKey = "handRecognitionTotalReps"

    private let potOddsLevelKey = "potOddsLevel"
    private let potOddsAttemptsKey = "potOddsAttempts"
    private let potOddsTotalRepsKey = "potOddsTotalReps"

    // MARK: - Hand Recognition Progress

    func saveHandRecognitionProgress(_ progress: DrillProgress) {
        store.set(progress.currentLevel, forKey: handRecognitionLevelKey)
        store.set(progress.totalReps, forKey: handRecognitionTotalRepsKey)

        if let encoded = try? JSONEncoder().encode(progress.recentAttempts) {
            store.set(encoded, forKey: handRecognitionAttemptsKey)
        }

        store.synchronize()
    }

    func loadHandRecognitionProgress() -> DrillProgress {
        let level = store.longLong(forKey: handRecognitionLevelKey)
        let totalReps = store.longLong(forKey: handRecognitionTotalRepsKey)

        var attempts: [Bool] = []
        if let data = store.data(forKey: handRecognitionAttemptsKey),
           let decoded = try? JSONDecoder().decode([Bool].self, from: data) {
            attempts = decoded
        }

        return DrillProgress(
            currentLevel: level == 0 ? 1 : Int(level),
            recentAttempts: attempts,
            totalReps: Int(totalReps)
        )
    }

    // MARK: - Pot Odds Progress

    func savePotOddsProgress(_ progress: DrillProgress) {
        store.set(progress.currentLevel, forKey: potOddsLevelKey)
        store.set(progress.totalReps, forKey: potOddsTotalRepsKey)

        if let encoded = try? JSONEncoder().encode(progress.recentAttempts) {
            store.set(encoded, forKey: potOddsAttemptsKey)
        }

        store.synchronize()
    }

    func loadPotOddsProgress() -> DrillProgress {
        let level = store.longLong(forKey: potOddsLevelKey)
        let totalReps = store.longLong(forKey: potOddsTotalRepsKey)

        var attempts: [Bool] = []
        if let data = store.data(forKey: potOddsAttemptsKey),
           let decoded = try? JSONDecoder().decode([Bool].self, from: data) {
            attempts = decoded
        }

        return DrillProgress(
            currentLevel: level == 0 ? 1 : Int(level),
            recentAttempts: attempts,
            totalReps: Int(totalReps)
        )
    }
}
