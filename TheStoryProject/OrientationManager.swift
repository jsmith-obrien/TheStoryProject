#if canImport(UIKit)
import UIKit

// MARK: - App Delegate
// Accept every orientation iOS asks about. The app never restricts which
// orientations it supports — that's what causes letterboxing on iOS 26+.
// OrientedContainer rotates content in software so we always fill the
// screen regardless of which way the device is held.

final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        .all
    }
}
#endif
