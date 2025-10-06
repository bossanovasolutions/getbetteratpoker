//
//  ProgressController.swift
//  Poker Trainer
//

import Foundation

class ProgressController {

    /// Records an attempt and updates progress, checking for level changes
    /// - Parameters:
    ///   - progress: The drill progress to update
    ///   - isCorrect: Whether the attempt was correct
    /// - Returns: Level change if any occurred
    func recordAttempt(progress: inout DrillProgress, isCorrect: Bool) -> LevelChange {
        // Add to recent attempts (keep only last 20)
        progress.recentAttempts.append(isCorrect)
        if progress.recentAttempts.count > 20 {
            progress.recentAttempts.removeFirst()
        }

        progress.totalReps += 1

        // Check for level change only if we have 20 attempts
        guard progress.recentAttempts.count == 20 else {
            return .none
        }

        let accuracy = calculateAccuracy(attempts: progress.recentAttempts)

        if shouldLevelUp(accuracy: accuracy) {
            progress.currentLevel += 1
            progress.recentAttempts = [] // Reset for new level
            return .up
        } else if shouldLevelDown(accuracy: accuracy, currentLevel: progress.currentLevel) {
            progress.currentLevel -= 1
            progress.recentAttempts = [] // Reset for new level
            return .down
        }

        return .none
    }

    /// Calculates accuracy from an array of attempts
    /// - Parameter attempts: Array of boolean results
    /// - Returns: Accuracy as a decimal (0.0 to 1.0)
    func calculateAccuracy(attempts: [Bool]) -> Double {
        guard !attempts.isEmpty else { return 0.0 }
        let correct = attempts.filter { $0 }.count
        return Double(correct) / Double(attempts.count)
    }

    /// Determines if user should level up
    /// - Parameter accuracy: Current accuracy (0.0 to 1.0)
    /// - Returns: True if accuracy >= 0.80
    func shouldLevelUp(accuracy: Double) -> Bool {
        return accuracy >= 0.80
    }

    /// Determines if user should level down
    /// - Parameters:
    ///   - accuracy: Current accuracy (0.0 to 1.0)
    ///   - currentLevel: Current level (cannot go below 1)
    /// - Returns: True if accuracy < 0.60 and level > 1
    func shouldLevelDown(accuracy: Double, currentLevel: Int) -> Bool {
        return accuracy < 0.60 && currentLevel > 1
    }
}
