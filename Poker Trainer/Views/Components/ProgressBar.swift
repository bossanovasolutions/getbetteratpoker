//
//  ProgressBar.swift
//  Poker Trainer
//

import SwiftUI

struct ProgressBar: View {
    let progress: Double // 0.0 to 1.0

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background
                Rectangle()
                    .fill(Color.appTextSecondary.opacity(0.3))
                    .frame(height: 8)

                // Fill
                Rectangle()
                    .fill(Color.appPrimary)
                    .frame(width: geometry.size.width * progress, height: 8)
            }
        }
        .frame(height: 8)
    }
}
