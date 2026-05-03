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
            let wantPortrait     = preferred == .portrait

            if windowIsPortrait == wantPortrait {
                // Window matches — render at its natural size.
                content()
                    .frame(width: geo.size.width, height: geo.size.height)
            } else {
                // Window is the wrong orientation — render at preferred
                // dimensions and rotate 90° to fill.
                content()
                    .frame(width: geo.size.height, height: geo.size.width)
                    .rotationEffect(.degrees(preferred == .landscape ? 90 : -90))
                    .position(x: geo.size.width / 2, y: geo.size.height / 2)
            }
        }
    }
}
#endif
