//
//  PotOddsDrillView.swift
//  Poker Trainer
//

import SwiftUI

struct PotOddsScenario {
    let pot: Int
    let bet: Int
    let equity: Double
}

struct PotOddsDrillView: View {
    @Binding var progress: DrillProgress
    @Environment(\.dismiss) private var dismiss

    @State private var scenarios: [PotOddsScenario] = []
    @State private var currentScenarioIndex = 0
    @State private var showFeedback = false
    @State private var isCorrect = false
    @State private var feedbackExplanation: String?

    private let potOddsController = PotOddsController()
    private let progressController = ProgressController()
    private let storageController = StorageController()

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: AppSpacing.md) {
                // Header
                HStack {
                    Text("Pot Odds")
                        .font(.system(size: AppFontSize.header, design: .monospaced))
                        .foregroundColor(.appTextPrimary)

                    Spacer()

                    Text("Level \(progress.currentLevel)")
                        .font(.system(size: AppFontSize.body, design: .monospaced))
                        .foregroundColor(.appTextSecondary)
                }
                .padding(.horizontal, AppSpacing.sm)

                // Progress indicator
                if !progress.recentAttempts.isEmpty {
                    VStack(spacing: AppSpacing.xs) {
                        Text("Accuracy: \(Int(progressController.calculateAccuracy(attempts: progress.recentAttempts) * 100))%")
                            .font(.system(size: AppFontSize.body, design: .monospaced))
                            .foregroundColor(.appTextSecondary)

                        ProgressBar(progress: progressController.calculateAccuracy(attempts: progress.recentAttempts))
                            .padding(.horizontal, AppSpacing.sm)
                    }
                }

                Spacer()

                if currentScenarioIndex < scenarios.count {
                    let scenario = scenarios[currentScenarioIndex]

                    VStack(spacing: AppSpacing.lg) {
                        // Scenario display
                        VStack(spacing: AppSpacing.md) {
                            Text("Pot: $\(scenario.pot)")
                                .font(.system(size: AppFontSize.content, design: .monospaced))
                                .foregroundColor(.appTextPrimary)

                            Text("Bet to call: $\(scenario.bet)")
                                .font(.system(size: AppFontSize.content, design: .monospaced))
                                .foregroundColor(.appTextPrimary)

                            Text("Your equity: \(Int(scenario.equity * 100))%")
                                .font(.system(size: AppFontSize.header, design: .monospaced))
                                .foregroundColor(.appTextSecondary)
                        }
                        .padding(AppSpacing.md)
                        .background(Color.appPrimary.opacity(0.1))
                        .overlay(
                            Rectangle()
                                .stroke(Color.appPrimary, lineWidth: 2)
                        )
                        .padding(.horizontal, AppSpacing.sm)

                        // Action buttons
                        VStack(spacing: AppSpacing.sm) {
                            ChunkyButton(title: "Call") {
                                handleAnswer(decision: true, scenario: scenario)
                            }

                            ChunkyButton(title: "Fold") {
                                handleAnswer(decision: false, scenario: scenario)
                            }
                        }
                    }
                }

                Spacer()
            }
            .frame(maxWidth: 600)
            .padding(.horizontal, AppSpacing.sm)
            .padding(.vertical, AppSpacing.md)

            // Feedback overlay
            if showFeedback {
                Color.black.opacity(0.7)
                    .ignoresSafeArea()
                    .onTapGesture {
                        // Prevent dismissing by tap
                    }

                FeedbackOverlay(isCorrect: isCorrect, explanation: feedbackExplanation)
                    .padding(AppSpacing.md)
            }
        }
        .navigationBarBackButtonHidden(false)
        .onAppear {
            if scenarios.isEmpty {
                scenarios = generateLevel1Scenarios()
            }
        }
    }

    private func handleAnswer(decision: Bool, scenario: PotOddsScenario) {
        let potOdds = potOddsController.calculatePotOdds(pot: scenario.pot, bet: scenario.bet)
        let shouldCall = potOddsController.isProfitableCall(potOdds: potOdds, equity: scenario.equity)

        let correct = decision == shouldCall
        isCorrect = correct

        let requiredEquity = Int(potOdds * 100)
        let actualEquity = Int(scenario.equity * 100)

        if correct {
            feedbackExplanation = nil
        } else {
            if shouldCall {
                feedbackExplanation = "Should Call: Need \(requiredEquity)%, have \(actualEquity)%"
            } else {
                feedbackExplanation = "Should Fold: Need \(requiredEquity)%, have \(actualEquity)%"
            }
        }

        // Haptic feedback
        if correct {
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
        } else {
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }

        // Update progress
        let levelChange = progressController.recordAttempt(progress: &progress, isCorrect: correct)
        storageController.savePotOddsProgress(progress)

        // Show level change notification
        if levelChange == .up {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        } else if levelChange == .down {
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.warning)
        }

        // Show feedback
        showFeedback = true

        // Auto-advance
        DispatchQueue.main.asyncAfter(deadline: .now() + (correct ? 1.0 : 2.0)) {
            showFeedback = false
            currentScenarioIndex += 1

            if currentScenarioIndex >= scenarios.count {
                currentScenarioIndex = 0
                scenarios = generateLevel1Scenarios()
            }
        }
    }

    private func generateLevel1Scenarios() -> [PotOddsScenario] {
        let scenarios = [
            // Clear calls (equity > pot odds)
            PotOddsScenario(pot: 100, bet: 25, equity: 0.35),  // Need 20%, have 35%
            PotOddsScenario(pot: 100, bet: 50, equity: 0.50),  // Need 33%, have 50%
            PotOddsScenario(pot: 200, bet: 50, equity: 0.40),  // Need 20%, have 40%
            PotOddsScenario(pot: 150, bet: 50, equity: 0.35),  // Need 25%, have 35%

            // Clear folds (equity < pot odds)
            PotOddsScenario(pot: 100, bet: 50, equity: 0.20),  // Need 33%, have 20%
            PotOddsScenario(pot: 100, bet: 75, equity: 0.25),  // Need 43%, have 25%
            PotOddsScenario(pot: 200, bet: 100, equity: 0.25), // Need 33%, have 25%
            PotOddsScenario(pot: 80, bet: 40, equity: 0.25),   // Need 33%, have 25%

            // Close decisions
            PotOddsScenario(pot: 100, bet: 25, equity: 0.25),  // Need 20%, have 25% (call)
            PotOddsScenario(pot: 100, bet: 50, equity: 0.30),  // Need 33%, have 30% (fold)
            PotOddsScenario(pot: 200, bet: 40, equity: 0.18),  // Need 17%, have 18% (call)
            PotOddsScenario(pot: 150, bet: 75, equity: 0.30),  // Need 33%, have 30% (fold)

            // More variety
            PotOddsScenario(pot: 60, bet: 20, equity: 0.35),   // Need 25%, have 35%
            PotOddsScenario(pot: 120, bet: 30, equity: 0.25),  // Need 20%, have 25%
            PotOddsScenario(pot: 90, bet: 30, equity: 0.20),   // Need 25%, have 20%
            PotOddsScenario(pot: 180, bet: 60, equity: 0.30),  // Need 25%, have 30%
            PotOddsScenario(pot: 100, bet: 100, equity: 0.45), // Need 50%, have 45%
            PotOddsScenario(pot: 100, bet: 100, equity: 0.55), // Need 50%, have 55%
            PotOddsScenario(pot: 75, bet: 25, equity: 0.30),   // Need 25%, have 30%
            PotOddsScenario(pot: 125, bet: 25, equity: 0.20),  // Need 17%, have 20%
        ]

        return scenarios.shuffled()
    }
}
