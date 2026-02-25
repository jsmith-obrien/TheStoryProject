import SwiftUI
import Combine

// MARK: - Memory Fragment
struct MemoryFragment: Identifiable {
    let id: String
    let title: String
    let body: String
    let nodeId: Int
    let hint: String  // what to tap/hover to find it
}

// MARK: - Hotspot
struct Hotspot {
    let id: String
    let xRatio: Double   // proportional position in illustration
    let yRatio: Double
    let radius: Double
    let fragmentId: String
}

// MARK: - Discovery State
class DiscoveryState: ObservableObject {
    @Published var discoveredFragments: Set<String> = []
    @Published var activeFragment: MemoryFragment? = nil
    @Published var showingFragment: Bool = false
    @Published var show2108: Bool = false

    func discover(_ fragment: MemoryFragment) {
        discoveredFragments.insert(fragment.id)
        activeFragment = fragment
        withAnimation(.easeInOut(duration: 0.4)) {
            showingFragment = true
        }
    }

    func dismiss() {
        withAnimation(.easeInOut(duration: 0.3)) {
            showingFragment = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            self.activeFragment = nil
        }
    }

    func trigger2108() {
        withAnimation(.easeIn(duration: 0.8)) {
            show2108 = true
        }
    }

    func isDiscovered(_ id: String) -> Bool {
        discoveredFragments.contains(id)
    }
}

// MARK: - All Fragments
struct Fragments {
    static let all: [MemoryFragment] = [

        // Node 0 — The Porch
        MemoryFragment(
            id: "porch_cigarette",
            title: "The Cigarette",
            body: "He'd bummed it from someone at a party earlier that week. He almost didn't go to that party. He's thought about that more than once.",
            nodeId: 0,
            hint: "the cigarette"
        ),
        MemoryFragment(
            id: "porch_window",
            title: "The Window",
            body: "Their roommate was inside. Watching TV. Completely unaware that everything was changing twelve feet away.",
            nodeId: 0,
            hint: "the window"
        ),
        MemoryFragment(
            id: "porch_light",
            title: "The Light",
            body: "The porch bulb had been blown since they moved in. Someone finally fixed it that week. He's always thought about that. Small things.",
            nodeId: 0,
            hint: "the porch light"
        ),

        // Node 1 — The Kitchen
        MemoryFragment(
            id: "kitchen_familyguy",
            title: "Family Guy",
            body: "They used to watch Family Guy DVDs in bed together in those early days. That was the texture of it. Terrible television and her laughing next to him. He loved it.",
            nodeId: 1,
            hint: "something in the kitchen"
        ),

        // Node 3 — The Neighbor
        MemoryFragment(
            id: "neighbor_record",
            title: "The Record",
            body: "Their personal best was eleven seconds from car door to second floor landing. She had the key out before they hit the sidewalk. He still considers this one of their finest achievements.",
            nodeId: 3,
            hint: "the stairwell"
        ),

        // Node 4 — The First House
        MemoryFragment(
            id: "house_tile",
            title: "The Tile",
            body: "There was an argument about tile. There is always an argument about tile. They have now had this argument in four houses and they will have it again in the fifth. This is also love.",
            nodeId: 4,
            hint: "something in the walls"
        ),

        // Node 8 — The Princess
        MemoryFragment(
            id: "princess_bease",
            title: "Bease",
            body: "Her sister Ariel. It took time. She accepted him before he expected it — before he deserved it, maybe. When she came to stay and help with Audrey it just felt different. Family showing up. He calls her Bease now. She lets him.",
            nodeId: 8,
            hint: "something in the crowd"
        ),

        // Node 9 — Miles and Audrey
        MemoryFragment(
            id: "kids_watching",
            title: "The Thing She Does",
            body: "When one of the kids is struggling, she doesn't fix it right away. She sits down to their level. Physically. Gets low. Stays there. He has watched this from doorways more times than she knows. It gets him every time.",
            nodeId: 9,
            hint: "something she does"
        ),

        // Node 12 — Safety
        MemoryFragment(
            id: "safety_word",
            title: "The Word",
            body: "He has never said this word out loud to her. Not like this. Safety. It costs something to say it. She's reading it now.",
            nodeId: 12,
            hint: "a word in the story"
        )
    ]

    static func forNode(_ nodeId: Int) -> [MemoryFragment] {
        all.filter { $0.nodeId == nodeId }
    }

    static func find(_ id: String) -> MemoryFragment? {
        all.first { $0.id == id }
    }
}

// MARK: - Hotspots per node
struct Hotspots {
    static let all: [Int: [Hotspot]] = [
        0: [
            Hotspot(id: "porch_cigarette", xRatio: 0.48, yRatio: 0.44, radius: 22, fragmentId: "porch_cigarette"),
            Hotspot(id: "porch_window",    xRatio: 0.31, yRatio: 0.43, radius: 30, fragmentId: "porch_window"),
            Hotspot(id: "porch_light",     xRatio: 0.50, yRatio: 0.18, radius: 20, fragmentId: "porch_light"),
        ],
        1: [
            Hotspot(id: "kitchen_familyguy", xRatio: 0.50, yRatio: 0.55, radius: 40, fragmentId: "kitchen_familyguy"),
        ],
        3: [
            Hotspot(id: "neighbor_record", xRatio: 0.50, yRatio: 0.60, radius: 40, fragmentId: "neighbor_record"),
        ],
        4: [
            Hotspot(id: "house_tile", xRatio: 0.50, yRatio: 0.50, radius: 40, fragmentId: "house_tile"),
        ],
        8: [
            Hotspot(id: "princess_bease", xRatio: 0.75, yRatio: 0.55, radius: 35, fragmentId: "princess_bease"),
        ],
        9: [
            Hotspot(id: "kids_watching", xRatio: 0.35, yRatio: 0.55, radius: 40, fragmentId: "kids_watching"),
        ],
        12: [
            Hotspot(id: "safety_word", xRatio: 0.50, yRatio: 0.50, radius: 40, fragmentId: "safety_word"),
        ]
    ]

    static func forNode(_ nodeId: Int) -> [Hotspot] {
        all[nodeId] ?? []
    }
}
