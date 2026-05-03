import SwiftUI

#if canImport(UIKit)
import UIKit

@main
struct TheStoryProjectApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    @StateObject private var appState  = AppState()
    @StateObject private var discovery = DiscoveryState()

    var body: some Scene {
        WindowGroup {
            ZStack {
                // Paper-toned background prevents white/black flashes during
                // the cover ↔ book screen swaps.
                Color(red: 0.91, green: 0.86, blue: 0.76)
                    .ignoresSafeArea()

                switch appState.currentScreen {
                case .frontCover:
                    OrientedContainer(preferred: .portrait) {
                        FrontCoverView()
                            .environmentObject(appState)
                    }
                case .book:
                    OrientedContainer(preferred: .landscape) {
                        BookView()
                            .environmentObject(appState)
                            .environmentObject(discovery)
                    }
                case .backCover:
                    OrientedContainer(preferred: .portrait) {
                        BackCoverView()
                            .environmentObject(appState)
                            .environmentObject(discovery)
                    }
                }

                if discovery.showingFragment, let fragment = discovery.activeFragment {
                    DiscoveryPopup(fragment: fragment) {
                        discovery.dismiss()
                    }
                    .transition(.opacity)
                    .zIndex(10)
                }
            }
            .ignoresSafeArea()
            .statusBarHidden(true)
            .persistentSystemOverlays(.hidden)
        }
    }
}

#else

// macOS fallback (target retired per brief §2 — kept so build doesn't break)
@main
struct TheStoryProjectApp: App {
    @StateObject private var discovery = DiscoveryState()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

#endif
