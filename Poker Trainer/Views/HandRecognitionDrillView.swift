//
//  HandRecognitionDrillView.swift
//  Poker Trainer
//

import SwiftUI

struct HandRecognitionDrillView: View {
    @Binding var progress: DrillProgress
    @Environment(\.dismiss) private var dismiss

    @State private var handPairs: [HandPair] = []
    @State private var currentPairIndex = 0
    @State private var showFeedback = false
    @State private var isCorrect = false
    @State private var feedbackExplanation: String?

    private let handComparisonController = HandComparisonController()
    private let handEvaluationController = HandEvaluationController()
    private let progressController = ProgressController()
    private let storageController = StorageController()

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: AppSpacing.md) {
                // Header
                HStack {
                    Text("Hand Recognition")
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

                if currentPairIndex < handPairs.count {
                    let currentPair = handPairs[currentPairIndex]

                    // Display hands vertically
                    VStack(spacing: AppSpacing.lg) {
                        // Show board for levels 2 and 3
                        if let board = currentPair.board {
                            BoardDisplay(board: board)
                        }

                        VStack(spacing: AppSpacing.sm) {
                            Text("Hand 1")
                                .font(.system(size: AppFontSize.body, design: .monospaced))
                                .foregroundColor(.appTextSecondary)

                            // Show hole cards for levels 2 and 3, full hand for level 1
                            if let holeCards = currentPair.hand1HoleCards {
                                HStack(spacing: AppSpacing.xs) {
                                    ForEach(holeCards.indices, id: \.self) { index in
                                        PlayingCard(card: holeCards[index])
                                    }
                                }
                            } else {
                                HStack(spacing: AppSpacing.xs) {
                                    ForEach(currentPair.hand1.cards.indices, id: \.self) { index in
                                        PlayingCard(card: currentPair.hand1.cards[index])
                                    }
                                }
                            }

                            ChunkyButton(title: "Hand 1 Wins") {
                                handleAnswer(selectedWinner: 1, correctWinner: currentPair.winner, explanation: currentPair.explanation)
                            }
                        }

                        VStack(spacing: AppSpacing.sm) {
                            Text("Hand 2")
                                .font(.system(size: AppFontSize.body, design: .monospaced))
                                .foregroundColor(.appTextSecondary)

                            // Show hole cards for levels 2 and 3, full hand for level 1
                            if let holeCards = currentPair.hand2HoleCards {
                                HStack(spacing: AppSpacing.xs) {
                                    ForEach(holeCards.indices, id: \.self) { index in
                                        PlayingCard(card: holeCards[index])
                                    }
                                }
                            } else {
                                HStack(spacing: AppSpacing.xs) {
                                    ForEach(currentPair.hand2.cards.indices, id: \.self) { index in
                                        PlayingCard(card: currentPair.hand2.cards[index])
                                    }
                                }
                            }

                            ChunkyButton(title: "Hand 2 Wins") {
                                handleAnswer(selectedWinner: 2, correctWinner: currentPair.winner, explanation: currentPair.explanation)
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
            if handPairs.isEmpty {
                loadPairsForCurrentLevel()
            }
        }
    }

    private func handleAnswer(selectedWinner: Int, correctWinner: Int, explanation: String) {
        let correct = selectedWinner == correctWinner
        isCorrect = correct
        feedbackExplanation = correct ? nil : explanation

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
        storageController.saveHandRecognitionProgress(progress)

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
            currentPairIndex += 1

            if currentPairIndex >= handPairs.count {
                currentPairIndex = 0
                loadPairsForCurrentLevel()
            }
        }
    }

    private func loadPairsForCurrentLevel() {
        switch progress.currentLevel {
        case 1:
            handPairs = HandPairBank.getShuffledLevel1Pairs()
        case 2:
            handPairs = HandPairBank.getShuffledLevel2Pairs()
        case 3:
            handPairs = HandPairBank.getShuffledLevel3Pairs()
        default:
            handPairs = HandPairBank.getShuffledLevel1Pairs()
        }
    }
}
