//
//  ProgressControllerTests.swift
//  Poker TrainerTests
//

import Testing
@testable import Poker_Trainer

struct ProgressControllerTests {

    @Test func testLevelUpAt80Percent() async throws {
        let controller = ProgressController()
        var progress = DrillProgress(currentLevel: 1, recentAttempts: [], totalReps: 0)

        // Create 16 correct and 4 incorrect (80% accuracy)
        for i in 0..<20 {
            let isCorrect = i < 16
            let levelChange = controller.recordAttempt(progress: &progress, isCorrect: isCorrect)
            if i == 19 {
                #expect(levelChange == .up)
                #expect(progress.currentLevel == 2)
            }
        }
    }

    @Test func testLevelDownAt60Percent() async throws {
        let controller = ProgressController()
        var progress = DrillProgress(currentLevel: 2, recentAttempts: [], totalReps: 0)

        // Create 11 correct and 9 incorrect (55% accuracy, below 60%)
        for i in 0..<20 {
            let isCorrect = i < 11
            let levelChange = controller.recordAttempt(progress: &progress, isCorrect: isCorrect)
            if i == 19 {
                #expect(levelChange == .down)
                #expect(progress.currentLevel == 1)
            }
        }
    }

    @Test func testNoLevelChangeWhenBetween60And80() async throws {
        let controller = ProgressController()
        var progress = DrillProgress(currentLevel: 1, recentAttempts: [], totalReps: 0)

        // Create 14 correct and 6 incorrect (70% accuracy)
        for i in 0..<20 {
            let isCorrect = i < 14
            let levelChange = controller.recordAttempt(progress: &progress, isCorrect: isCorrect)
            if i == 19 {
                #expect(levelChange == .none)
                #expect(progress.currentLevel == 1)
            }
        }
    }

    @Test func testRollingWindowOf20Attempts() async throws {
        let controller = ProgressController()
        var progress = DrillProgress(currentLevel: 1, recentAttempts: [], totalReps: 0)

        // Add 15 attempts with 70% accuracy (no level change should occur)
        for i in 0..<15 {
            let isCorrect = i < 10 // 10 correct, 5 incorrect = 66%
            _ = controller.recordAttempt(progress: &progress, isCorrect: isCorrect)
        }

        #expect(progress.recentAttempts.count == 15)
    }

    @Test func testCalculateAccuracy() async throws {
        let controller = ProgressController()

        let attempts = [true, true, false, true, false] // 60%
        let accuracy = controller.calculateAccuracy(attempts: attempts)
        #expect(abs(accuracy - 0.60) < 0.01)
    }

    @Test func testCannotLevelDownFromLevel1() async throws {
        let controller = ProgressController()
        var progress = DrillProgress(currentLevel: 1, recentAttempts: [], totalReps: 0)

        // Create very poor performance (10% accuracy)
        for i in 0..<20 {
            let isCorrect = i < 2
            let levelChange = controller.recordAttempt(progress: &progress, isCorrect: isCorrect)
            if i == 19 {
                #expect(levelChange == .none) // Cannot go below level 1
                #expect(progress.currentLevel == 1)
            }
        }
    }
}
