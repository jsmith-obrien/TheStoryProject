import SwiftUI

// MARK: - Book View
// UIPageViewController(.pageCurl) wrapped for SwiftUI.
// Per brief §5: real paper-curl geometry, page-content texture on the
// curling surface. The curl is UIKit's; the page contents are ours.
//
// Guarded with #if canImport(UIKit) so this file compiles cleanly on
// macOS / Vision until the macOS target is removed from the project.

#if canImport(UIKit)

import UIKit

struct BookView: UIViewControllerRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIViewController(context: Context) -> UIPageViewController {
        let pvc = UIPageViewController(
            transitionStyle: .pageCurl,
            navigationOrientation: .horizontal,
            options: nil
        )
        pvc.dataSource = context.coordinator
        pvc.view.backgroundColor = UIColor(BookPalette.paperDeep)

        let initial = context.coordinator.spreadController(for: 0)
        pvc.setViewControllers([initial], direction: .forward, animated: false)
        return pvc
    }

    func updateUIViewController(_ uiViewController: UIPageViewController, context: Context) {
        // Static book — no external state drives page changes.
    }

    // MARK: - Coordinator (UIPageViewControllerDataSource)

    final class Coordinator: NSObject, UIPageViewControllerDataSource {
        private var cache: [Int: SpreadHostingController] = [:]

        func spreadController(for index: Int) -> SpreadHostingController {
            if let existing = cache[index] { return existing }
            let node = Story.nodes[index]
            let host = SpreadHostingController(index: index, rootView: SpreadView(node: node))
            cache[index] = host
            return host
        }

        func pageViewController(_ pageViewController: UIPageViewController,
                                viewControllerBefore viewController: UIViewController) -> UIViewController? {
            guard let current = viewController as? SpreadHostingController else { return nil }
            let prev = current.index - 1
            guard prev >= 0 else { return nil }
            return spreadController(for: prev)
        }

        func pageViewController(_ pageViewController: UIPageViewController,
                                viewControllerAfter viewController: UIViewController) -> UIViewController? {
            guard let current = viewController as? SpreadHostingController else { return nil }
            let next = current.index + 1
            guard next < Story.nodes.count else { return nil }
            return spreadController(for: next)
        }
    }
}

// MARK: - Spread Hosting Controller
// UIHostingController subclass that remembers its spread index so the
// data source can compute neighbors without fragile view-tag tricks.

final class SpreadHostingController: UIHostingController<SpreadView> {
    let index: Int

    init(index: Int, rootView: SpreadView) {
        self.index = index
        super.init(rootView: rootView)
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

#endif
