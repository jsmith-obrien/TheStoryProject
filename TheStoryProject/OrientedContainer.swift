#if canImport(UIKit)
import SwiftUI

// MARK: - Oriented Container
// Wraps a view at a fixed preferred aspect ratio (portrait or landscape)
// regardless of how the device is held.
//
// If the actual window matches the preferred orientation: render normally.
// If the window is the OPPOSITE orientation: render at the preferred
// dimensions and rotate 90° so the content fills the window sideways.
//
// Effect on iOS 26+, where the OS no longer guarantees a fullscreen
// window in the locked orientation: the app always fills the screen,
// and content that "wants" landscape but is shown in a portrait window
// appears sideways — exactly the "real book" experience (rotate the
// device to read).

struct OrientedContainer<Content: View>: View {
    enum Preferred { case portrait, landscape }

    let preferred: Preferred
    @ViewBuilder var content: () -> Content

    var body: some View {
        GeometryReader { geo in
            let windowIsPortrait = geo.size.height > geo.size.width
            let matched = windowIsPortrait == (preferred == .portrait)
            let angle: Double = matched ? 0 : (preferred == .landscape ? 90 : -90)

            content()
                .frame(
                    width:  matched ? geo.size.width  : geo.size.height,
                    height: matched ? geo.size.height : geo.size.width
                )
                .rotationEffect(.degrees(angle))
                .position(x: geo.size.width / 2, y: geo.size.height / 2)
                // Re-orienting is a hard cut, never a tween. Without this the
                // screen-change withAnimation in AppState (and device turns)
                // animate the 90° software flip — a pointless spin, since the
                // content doesn't actually change. The content keeps its own
                // animations: those originate below this transaction, not
                // inherited from above it.
                .transaction { $0.animation = nil }
        }
    }
}
#endif
