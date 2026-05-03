#if canImport(UIKit)
import SwiftUI
import UIKit
import Combine

// MARK: - App State
// Owns the screen state machine. Three screens:
//   .frontCover  — wants portrait,  rendered via OrientedContainer
//   .book        — wants landscape, rendered via OrientedContainer
//   .backCover   — wants portrait,  rendered via OrientedContainer
//
// We do NOT request device-orientation changes anymore. On iOS 26 those
// requests cause iOS to letterbox the app in a smaller window of the
// requested orientation, which looks awful. Instead OrientedContainer
// rotates the content 90° in software whenever the window iOS gave us
// is the wrong shape, so the app always fills the screen — sideways
// when the device is the "wrong" way, until the user rotates it.

final class AppState: ObservableObject {

    enum Screen { case frontCover, book, backCover }

    @Published var currentScreen: Screen = .frontCover
    @Published var backCoverReached: Bool = UserDefaults.standard.bool(forKey: "backCoverReached")

    // MARK: - Transitions

    /// .frontCover → .book
    func openBook() {
        withAnimation(.easeIn(duration: 0.4)) {
            currentScreen = .book
        }
    }

    /// .book → .backCover (after the page-curl hits the end-of-book sentinel)
    func reachBackCover() {
        markBackCoverReached()
        withAnimation(.easeIn(duration: 0.4)) {
            currentScreen = .backCover
        }
    }

    /// .backCover → .frontCover
    func returnToFrontCover() {
        withAnimation(.easeOut(duration: 0.35)) {
            currentScreen = .frontCover
        }
    }

    /// .backCover → .book ("open the book again")
    func reopenBook() {
        withAnimation(.easeIn(duration: 0.4)) {
            currentScreen = .book
        }
    }

    // MARK: - Persistence

    private func markBackCoverReached() {
        guard !backCoverReached else { return }
        backCoverReached = true
        UserDefaults.standard.set(true, forKey: "backCoverReached")
    }
}
#endif
