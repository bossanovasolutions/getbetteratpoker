//
//  HomeView.swift
//  Poker Trainer
//

import SwiftUI

struct HomeView: View {
    @State private var handRecognitionProgress: DrillProgress
    @State private var potOddsProgress: DrillProgress
    @State private var navigateToHandRecognition = false
    @State private var navigateToPotOdds = false

    private let storageController = StorageController()

    init() {
        let storage = StorageController()
        _handRecognitionProgress = State(initialValue: storage.loadHandRecognitionProgress())
        _potOddsProgress = State(initialValue: storage.loadPotOddsProgress())
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                VStack(spacing: AppSpacing.md) {
                    Text("POKER PRACTICE")
                        .font(.system(size: AppFontSize.header, design: .monospaced))
                        .foregroundColor(.appTextPrimary)
                        .padding(.top, AppSpacing.xl)

                    Spacer()

                    DrillCard(
                        title: "Hand Recognition",
                        level: handRecognitionProgress.currentLevel,
                        action: {
                            navigateToHandRecognition = true
                        }
                    )

                    DrillCard(
                        title: "Pot Odds",
                        level: potOddsProgress.currentLevel,
                        action: {
                            navigateToPotOdds = true
                        }
                    )

                    Spacer()
                }
                .frame(maxWidth: 600)
                .padding(.horizontal, AppSpacing.sm)
                .padding(.vertical, AppSpacing.md)
            }
            .navigationDestination(isPresented: $navigateToHandRecognition) {
                HandRecognitionDrillView(progress: $handRecognitionProgress)
            }
            .navigationDestination(isPresented: $navigateToPotOdds) {
                PotOddsDrillView(progress: $potOddsProgress)
            }
        }
    }
}
