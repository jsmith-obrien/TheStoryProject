import SwiftUI

// MARK: - Book View
// UIPageViewController(.pageCurl) wrapped for SwiftUI. Per brief §5: real
// paper-curl geometry; the curl is UIKit's, the page contents are ours.
//
// Page index mapping:
//   0 – Story.nodes.count-1   →  SpreadHostingController   (story spreads)
//   Story.nodes.count         →  EndOfBookSentinelController
//
// When the page curl lands on the sentinel, viewDidAppear fires
// AppState.reachBackCover(), which rotates the device to portrait and
// swaps the root view to BackCoverView. The sentinel is only briefly
// visible — long enough for the curl to complete, then the screen swaps.

#if canImport(UIKit)

import UIKit

struct BookView: UIViewControllerRepresentable {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var discovery: DiscoveryState

    func makeCoordinator() -> Coordinator {
        Coordinator(appState: appState, discovery: discovery)
    }

    func makeUIViewController(context: Context) -> UIPageViewController {
        let pvc = BookPageController(
            transitionStyle: .pageCurl,
            navigationOrientation: .horizontal,
            options: nil
        )
        pvc.dataSource = context.coordinator
        pvc.delegate = context.coordinator
        pvc.view.backgroundColor = UIColor(BookPalette.paperDeep)

        let initial = context.coordinator.spreadController(for: 0)
        pvc.setViewControllers([initial], direction: .forward, animated: false)
        return pvc
    }

    func updateUIViewController(_ uiViewController: UIPageViewController, context: Context) {}

    // MARK: - Coordinator

    final class Coordinator: NSObject, UIPageViewControllerDataSource, UIPageViewControllerDelegate {
        let appState: AppState
        let discovery: DiscoveryState
        private var spreadCache: [Int: SpreadHostingController] = [:]
        private var sentinelCache: EndOfBookSentinelController?
        private var frontSentinelCache: FrontCoverSentinelController?

        init(appState: AppState, discovery: DiscoveryState) {
            self.appState = appState
            self.discovery = discovery
        }

        func spreadController(for index: Int) -> SpreadHostingController {
            if let existing = spreadCache[index] { return existing }
            let node = Story.nodes[index]
            let host = SpreadHostingController(
                index: index,
                rootView: SpreadView(node: node).environmentObject(discovery)
            )
            spreadCache[index] = host
            return host
        }

        func sentinelController() -> EndOfBookSentinelController {
            if let existing = sentinelCache { return existing }
            let host = EndOfBookSentinelController(appState: appState)
            sentinelCache = host
            return host
        }

        func frontSentinelController() -> FrontCoverSentinelController {
            if let existing = frontSentinelCache { return existing }
            let host = FrontCoverSentinelController(appState: appState)
            frontSentinelCache = host
            return host
        }

        // MARK: Data Source

        func pageViewController(_ pageViewController: UIPageViewController,
                                viewControllerBefore viewController: UIViewController) -> UIViewController? {
            if viewController is EndOfBookSentinelController {
                return spreadController(for: Story.nodes.count - 1)
            }
            if viewController is FrontCoverSentinelController { return nil }
            guard let current = viewController as? SpreadHostingController else { return nil }
            let prev = current.index - 1
            // Curling back past the first spread lands on the front sentinel,
            // which returns to the title (mirrors the end-of-book sentinel).
            guard prev >= 0 else { return frontSentinelController() }
            return spreadController(for: prev)
        }

        func pageViewController(_ pageViewController: UIPageViewController,
                                viewControllerAfter viewController: UIViewController) -> UIViewController? {
            if viewController is EndOfBookSentinelController { return nil }
            if viewController is FrontCoverSentinelController {
                return spreadController(for: 0)
            }
            guard let current = viewController as? SpreadHostingController else { return nil }
            let next = current.index + 1
            if next < Story.nodes.count {
                return spreadController(for: next)
            }
            return sentinelController()
        }
    }
}

// MARK: - Spread Hosting Controller

final class SpreadHostingController: UIHostingController<AnyView> {
    let index: Int

    init(index: Int, rootView: some View) {
        self.index = index
        super.init(rootView: AnyView(rootView))
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(BookPalette.paperDeep)
        self.safeAreaRegions = []
    }

    override var prefersHomeIndicatorAutoHidden: Bool { true }
}

// MARK: - End of Book Sentinel
// A thin "the end" page that lives at index Story.nodes.count.
// Once the user curls to it and the curl animation finishes, this
// controller's viewDidAppear fires — and at that moment we trigger
// the rotation + swap to BackCoverView.

final class EndOfBookSentinelController: UIHostingController<AnyView> {
    private let appState: AppState
    private var hasFired = false

    init(appState: AppState) {
        self.appState = appState
        super.init(rootView: AnyView(EndOfBookSentinelView()))
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(BookPalette.paperDeep)
        self.safeAreaRegions = []
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasFired else { return }
        hasFired = true
        // Brief beat to let the curl finish landing, then transition.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.appState.reachBackCover()
        }
    }

    override var prefersHomeIndicatorAutoHidden: Bool { true }
}

private struct EndOfBookSentinelView: View {
    var body: some View {
        ZStack {
            BookPalette.paper.ignoresSafeArea()
            Text("the end.")
                .font(.system(size: 22, weight: .light, design: .serif))
                .italic()
                .tracking(3)
                .foregroundColor(BookPalette.inkMuted.opacity(0.65))
        }
    }
}

// MARK: - Front Cover Sentinel
// Mirror of EndOfBookSentinelController at the front: a thin flyleaf page
// before spread 0. Curling back onto it fires AppState.returnToFrontCover(),
// rotating back to portrait and swapping the root view to FrontCoverView —
// so swiping back from the first spread returns to the title.

final class FrontCoverSentinelController: UIHostingController<AnyView> {
    private let appState: AppState
    private var hasFired = false

    init(appState: AppState) {
        self.appState = appState
        super.init(rootView: AnyView(FrontSentinelView()))
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(BookPalette.paperDeep)
        self.safeAreaRegions = []
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !hasFired else { return }
        hasFired = true
        // Brief beat to let the curl finish landing, then transition.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) { [weak self] in
            self?.appState.returnToFrontCover()
        }
    }

    override var prefersHomeIndicatorAutoHidden: Bool { true }
}

private struct FrontSentinelView: View {
    var body: some View {
        BookPalette.paper.ignoresSafeArea()
    }
}

// MARK: - Book Page Controller

final class BookPageController: UIPageViewController {
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var childForHomeIndicatorAutoHidden: UIViewController? {
        viewControllers?.first
    }
}

#endif
