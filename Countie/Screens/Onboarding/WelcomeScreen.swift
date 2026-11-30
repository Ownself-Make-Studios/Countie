//
//  Welcome.swift
//  Countie
//
//  Created by Nabil Ridhwan on 22/6/25.
//

import DotLottie
import SwiftUI

struct Welcome: View {
    var isActive = true

    var body: some View {
        VStack {
            WelcomeAnimation(isActive: isActive)
                .padding(.vertical, 24)

            VStack(spacing: 12) {
                Text("Countie")
                    .font(.largeTitle)
                    .bold()

                Text("Good things take time.")
                    .foregroundStyle(.secondary)

                Text("We’ll keep track of it for you.")
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 24)
        }
        .multilineTextAlignment(.center)
        .padding(28)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct WelcomeAnimation: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var scenePhase
    @State private var animation: DotLottieAnimation?

    let isActive: Bool

    private var themeID: String {
        colorScheme == .dark ? "dark" : "default"
    }

    private var shouldPlay: Bool {
        isActive && scenePhase == .active && !reduceMotion
    }

    var body: some View {
        Group {
            if let animation {
                DotLottieView(dotLottie: animation)
            } else {
                Image("OnboardingLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .aspectRatio(400.0 / 360.0, contentMode: .fit)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .onAppear {
            if animation == nil {
                let player = DotLottieAnimation(
                    fileName: "countie-welcome-final",
                    config: AnimationConfig(loop: true)
                )
                if player.isLoaded() {
                    player.setTheme(themeID)
                    player.framerate = 60
                    animation = player
                }
            }
            updatePlayback()
        }
        .onChange(of: themeID) { _, newTheme in
            animation?.setTheme(newTheme)
        }
        .onChange(of: shouldPlay) {
            updatePlayback()
        }
        .onChange(of: reduceMotion) {
            if reduceMotion {
                animation?.setFrame(frame: 0)
            }
        }
        .onDisappear {
            animation?.pause()
        }
    }

    private func updatePlayback() {
        if shouldPlay {
            animation?.play()
        } else {
            animation?.pause()
        }
    }
}

#Preview {
    Welcome()
}
