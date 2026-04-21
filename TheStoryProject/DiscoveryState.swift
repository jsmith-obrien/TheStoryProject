import SwiftUI
import Combine

// MARK: - Discovery Types
enum DiscoveryType {
    case fragment    // Original memory fragments
    case thought     // "What I Was Thinking" internal monologue
    case photo       // Hidden polaroid-style photos
}

// MARK: - Memory Fragment
struct MemoryFragment: Identifiable {
    let id: String
    let title: String
    let body: String
    let nodeId: Int
    let hint: String
    let type: DiscoveryType
    let imageName: String?

    init(id: String, title: String, body: String, nodeId: Int, hint: String, type: DiscoveryType = .fragment, imageName: String? = nil) {
        self.id = id
        self.title = title
        self.body = body
        self.nodeId = nodeId
        self.hint = hint
        self.type = type
        self.imageName = imageName
    }
}

// MARK: - Hotspot
struct Hotspot {
    let id: String
    let xRatio: Double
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

    var photosFound: [String] { discoveredFragments.filter { id in
        Fragments.find(id)?.type == .photo
    }.sorted() }

    var thoughtsRevealed: [String] { discoveredFragments.filter { id in
        Fragments.find(id)?.type == .thought
    }.sorted() }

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

        // ─── NODE 0: THE PORCH ───

        MemoryFragment(
            id: "porch_cigarette",
            title: "The Cigarette",
            body: "He'd been meaning to quit. Standing here, talking too long, not going inside — this wasn't helping. He was okay with that.",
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
        MemoryFragment(
            id: "porch_thought",
            title: "What I Was Thinking",
            body: "We both smoked. That part was real. But we didn't need to every time. Or for that long. We just weren't going inside.",
            nodeId: 0,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "porch_photo",
            title: "The Excuse",
            body: "Sorry I ate your Special K and blamed it on the fat guy in the basement :(",
            nodeId: 0,
            hint: "a hidden photo",
            type: .photo,
            imageName: "PorchPhoto"
        ),

        // ─── NODE 1: THE HOUSE ───

        MemoryFragment(
            id: "house_thought",
            title: "What I Was Thinking",
            body: "We were texting each other from the same room. Sitting right there. Phones hidden like teenagers. As if nobody could see us smiling at our screens.",
            nodeId: 1,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "house_photo",
            title: "Subtle",
            body: "Subtle.",
            nodeId: 1,
            hint: "a hidden photo",
            type: .photo
        ),
        MemoryFragment(
            id: "house_familyguy",
            title: "Family Guy",
            body: "They used to watch Family Guy DVDs in bed together in those early days. That was the texture of it. Terrible television and her laughing next to him. He loved it.",
            nodeId: 1,
            hint: "something in the room"
        ),

        // ─── NODE 2: THE KITCHEN ───

        MemoryFragment(
            id: "kitchen_thought",
            title: "What I Was Thinking",
            body: "We kept finding reasons to pass close. Neither of us was talking about it. Neither of us was stopping.",
            nodeId: 2,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "kitchen_photo",
            title: "No Words Needed",
            body: "We never talked about it. We didn't have to.",
            nodeId: 2,
            hint: "a hidden photo",
            type: .photo
        ),

        // ─── NODE 3: THE HALLWAY ───

        MemoryFragment(
            id: "hallway_thought",
            title: "What I Was Thinking",
            body: "She walked past me and I just... didn't move. I was supposed to move. I didn't move.",
            nodeId: 3,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "hallway_photo",
            title: "Plenty of Room",
            body: "There was plenty of room.",
            nodeId: 3,
            hint: "a hidden photo",
            type: .photo
        ),

        // ─── NODE 4: SHIKI ───

        MemoryFragment(
            id: "shiki_thought",
            title: "What I Was Thinking",
            body: "I wanted her to think I was cultured. I wasn't. Roman had been bringing me to Shiki for years. I was just following his lead and hoping it worked. She never asked how I knew about it. I never said.",
            nodeId: 4,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "shiki_photo",
            title: "The Boat",
            body: "A ridiculous amount of fish on a wooden boat. Eight tables. One sushi bar. Nobody in the world but us.",
            nodeId: 4,
            hint: "a hidden photo",
            type: .photo,
            imageName: "ShikiPhoto"
        ),
        MemoryFragment(
            id: "shiki_roman",
            title: "Roman",
            body: "My old boss. Dear friend. Took me to Shiki more times than I can count. He's the reason I knew the place existed. I never told her that. Not until much later.",
            nodeId: 4,
            hint: "how he knew the place"
        ),
        MemoryFragment(
            id: "shiki_spicytuna",
            title: "The Spicy Tuna",
            body: "She loved the spicy tuna. Kept going back to it. Still orders it first, every time, seventeen years later.",
            nodeId: 4,
            hint: "what she kept ordering"
        ),

        // ─── NODE 5: THE CONVERSATION ───

        MemoryFragment(
            id: "conversation_thought",
            title: "What I Was Thinking",
            body: "She's going to say casual. That's what they always say. I was already rehearsing how to act like I was fine with it. And then she said white picket fence. And 2.4 kids. And I just stood there.",
            nodeId: 5,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "conversation_photo",
            title: "The Surprise",
            body: "This is where she surprised me.",
            nodeId: 5,
            hint: "a hidden photo",
            type: .photo
        ),

        // ─── NODE 6: THE NEIGHBOR ───

        MemoryFragment(
            id: "neighbor_thought",
            title: "What I Was Thinking",
            body: "We never once made a plan. Every single time it was just — park, look at each other, run. We lost more than we won.",
            nodeId: 6,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "neighbor_photo",
            title: "GO",
            body: "She's already at the sidewalk. GO.",
            nodeId: 6,
            hint: "a hidden photo",
            type: .photo
        ),
        MemoryFragment(
            id: "neighbor_record",
            title: "The Record",
            body: "Their personal best was eleven seconds from car door to second floor landing. She had the key out before they hit the sidewalk. He still considers this one of their finest achievements.",
            nodeId: 6,
            hint: "the stairwell"
        ),

        // ─── NODE 7: THE GAZEBO ───

        MemoryFragment(
            id: "gazebo_thought",
            title: "What I Was Thinking",
            body: "She was turning away. I almost waited. I didn't wait. I got on one knee and I was shaking so hard I put the ring on the wrong hand. She didn't notice. I think. I hope.",
            nodeId: 7,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "gazebo_photo",
            title: "The Pier",
            body: "It was drizzling when we walked out. It was not drizzling when we walked back.",
            nodeId: 7,
            hint: "a hidden photo",
            type: .photo,
            imageName: "GazeboPhoto"
        ),
        MemoryFragment(
            id: "gazebo_receipt",
            title: "The Receipt",
            body: "The ring receipt sat on her dresser. In plain view. For a month. She never once saw it. He kept walking past it, half hoping she'd notice and half relieved she didn't.",
            nodeId: 7,
            hint: "something she never saw"
        ),

        // ─── NODE 8: THE WALK BACK ───

        MemoryFragment(
            id: "walkback_thought",
            title: "What I Was Thinking",
            body: "She already had the whole wedding built in her head. I could see it happening behind her eyes. I hadn't even caught up to the yes yet and she was already two months out from the altar.",
            nodeId: 8,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "walkback_wood",
            title: "Engagement Wood",
            body: "5/11/08. Stolen from The Chill Room at The Old Toad — Patrick's gift, emblazoned with the date. To remember, for all time. They still have it.",
            nodeId: 8,
            hint: "something adrift"
        ),

        // ─── NODE 9: THE FIRST HOUSE ───

        MemoryFragment(
            id: "firsthouse_thought",
            title: "What I Was Thinking",
            body: "I was a welfare kid signing a deed. I didn't know how to picture myself here. She saw someone I hadn't met yet and put his name next to hers. I'm still catching up to that guy.",
            nodeId: 9,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "firsthouse_hearts",
            title: "Her Face",
            body: "Pure joy. Not nervous, not hedging — she had already moved in, in her head. He watched her and thought: she believes this is going to work.",
            nodeId: 9,
            hint: "her reaction"
        ),
        MemoryFragment(
            id: "firsthouse_gift",
            title: "What She Gave Him",
            body: "Stability. The thing he'd never had a full year of. She handed him a life he couldn't have bought himself, and trusted him to grow into it. He's never forgotten that.",
            nodeId: 9,
            hint: "the gift"
        ),

        // ─── NODE 10: THE PRINCESS ───

        MemoryFragment(
            id: "princess_thought",
            title: "What I Was Thinking",
            body: "I wasn't nervous about marrying her. That was the easiest thing I've ever done. I was terrified of the crowd. Every single person looking at me. She made it look effortless. I was barely breathing.",
            nodeId: 10,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "princess_photo",
            title: "The Princess",
            body: "Some kid we'd never met. He just said it.",
            nodeId: 10,
            hint: "a hidden photo",
            type: .photo
        ),
        MemoryFragment(
            id: "princess_dress",
            title: "The Dress",
            body: "I saw her in that dress and everything went quiet. Just — quiet.",
            nodeId: 10,
            hint: "the dress",
            type: .thought
        ),
        MemoryFragment(
            id: "princess_bease",
            title: "Bease",
            body: "Her sister Ariel. It took time. She accepted him before he expected it — before he deserved it, maybe. When she came to stay and help with Audrey it just felt different. Family showing up. He calls her Bease now. She lets him.",
            nodeId: 10,
            hint: "something in the crowd"
        ),

        // ─── NODE 11: THE HARD CHAPTER ───

        MemoryFragment(
            id: "hard_thought",
            title: "What I Was Thinking",
            body: "I knew. If this didn't work — if we never had kids — we weren't going to make it. Not because we didn't love each other. Because the grief would have eaten us alive. I never said that. I just kept showing up.",
            nodeId: 11,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "hard_photo",
            title: "Again",
            body: "Again.",
            nodeId: 11,
            hint: "a hidden photo",
            type: .photo
        ),
        MemoryFragment(
            id: "hard_month6",
            title: "Month Six",
            body: "Sixth month. Last try before we had to do something else. I was hostile to every doctor. I was angry all the time. It consumed everything. And then it worked. And I didn't believe it at first.",
            nodeId: 11,
            hint: "the calendar",
            type: .thought
        ),

        // ─── NODE 12: THE KIDS ───

        MemoryFragment(
            id: "kids_audrey_thought",
            title: "What I Was Thinking — Audrey",
            body: "She handed me a test with two lines. After everything. Two lines. I couldn't speak.",
            nodeId: 12,
            hint: "Audrey's side",
            type: .thought
        ),
        MemoryFragment(
            id: "kids_audrey_photo",
            title: "Two Lines",
            body: "After eighteen months. Two lines.",
            nodeId: 12,
            hint: "Audrey's photo",
            type: .photo
        ),
        MemoryFragment(
            id: "kids_miles_thought",
            title: "What I Was Thinking — Miles",
            body: "We decided to try again. I was ready for another year and a half. It took two months. I thought I had more time to enjoy this.",
            nodeId: 12,
            hint: "Miles's side",
            type: .thought
        ),
        MemoryFragment(
            id: "kids_miles_photo",
            title: "That Was Fast",
            body: "That was fast.",
            nodeId: 12,
            hint: "Miles's photo",
            type: .photo
        ),
        MemoryFragment(
            id: "kids_watching",
            title: "The Thing She Does",
            body: "When one of the kids is struggling, she doesn't fix it right away. She sits down to their level. Physically. Gets low. Stays there. He has watched this from doorways more times than she knows. It gets him every time.",
            nodeId: 12,
            hint: "something she does"
        ),

        // ─── NODE 13: SAINT PAUL ───

        MemoryFragment(
            id: "saintpaul_thought",
            title: "What I Was Thinking",
            body: "She asked for a white picket fence and 2.4 kids. Standing in front of this house — a kid on each side, the dog at our feet — I thought: she got exactly what she ordered. Down to the decimal.",
            nodeId: 13,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "saintpaul_photo",
            title: "The Fence",
            body: "We don't actually have one. But she asked.",
            nodeId: 13,
            hint: "a hidden photo",
            type: .photo
        ),
        MemoryFragment(
            id: "saintpaul_dog",
            title: ".4 kid",
            body: ".4 kid",
            nodeId: 13,
            hint: "the dog"
        ),

        // ─── NODE 14: INVERNESS ───

        MemoryFragment(
            id: "inverness_thought",
            title: "What I Was Thinking",
            body: "We were five thousand miles from Saint Paul Blvd and I looked around and thought — I could live here. Not because of the castle or the river. Because they were with me. Anywhere they are could be home.",
            nodeId: 14,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "inverness_photo",
            title: "Five Thousand Miles",
            body: "Five thousand miles from home. Didn't matter.",
            nodeId: 14,
            hint: "a hidden photo",
            type: .photo
        ),

        // ─── NODE 15: THE ENDING ───

        MemoryFragment(
            id: "ending_thought",
            title: "What I Was Thinking",
            body: "Every story we walked through to get here — the porch, the kitchen, the rain, the tests, the kids, the house — I'd do all of it again. Every single part. I'm not looking back. I'm looking at what's next.",
            nodeId: 15,
            hint: "his thought",
            type: .thought
        ),
        MemoryFragment(
            id: "ending_photo",
            title: "Still Walking",
            body: "Still walking.",
            nodeId: 15,
            hint: "a hidden photo",
            type: .photo
        ),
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
            Hotspot(id: "porch_cigarette", xRatio: 0.57, yRatio: 0.65, radius: 20, fragmentId: "porch_cigarette"),
            Hotspot(id: "porch_window",    xRatio: 0.22, yRatio: 0.62, radius: 30, fragmentId: "porch_window"),
            Hotspot(id: "porch_light",     xRatio: 0.49, yRatio: 0.54, radius: 22, fragmentId: "porch_light"),
            Hotspot(id: "porch_thought",   xRatio: 0.46, yRatio: 0.75, radius: 26, fragmentId: "porch_thought"),
            Hotspot(id: "porch_photo",     xRatio: 0.85, yRatio: 0.25, radius: 26, fragmentId: "porch_photo"),
        ],
        1: [
            Hotspot(id: "house_thought",   xRatio: 0.45, yRatio: 0.50, radius: 30, fragmentId: "house_thought"),
            Hotspot(id: "house_photo",     xRatio: 0.65, yRatio: 0.60, radius: 22, fragmentId: "house_photo"),
            Hotspot(id: "house_familyguy", xRatio: 0.30, yRatio: 0.40, radius: 25, fragmentId: "house_familyguy"),
        ],
        2: [
            Hotspot(id: "kitchen_thought", xRatio: 0.45, yRatio: 0.50, radius: 30, fragmentId: "kitchen_thought"),
            Hotspot(id: "kitchen_photo",   xRatio: 0.25, yRatio: 0.45, radius: 22, fragmentId: "kitchen_photo"),
        ],
        3: [
            Hotspot(id: "hallway_thought", xRatio: 0.46, yRatio: 0.55, radius: 28, fragmentId: "hallway_thought"),
            Hotspot(id: "hallway_photo",   xRatio: 0.55, yRatio: 0.40, radius: 20, fragmentId: "hallway_photo"),
        ],
        4: [
            Hotspot(id: "shiki_thought", xRatio: 0.42, yRatio: 0.50, radius: 28, fragmentId: "shiki_thought"),
            Hotspot(id: "shiki_photo",   xRatio: 0.58, yRatio: 0.68, radius: 24, fragmentId: "shiki_photo"),
            Hotspot(id: "shiki_roman",   xRatio: 0.18, yRatio: 0.40, radius: 26, fragmentId: "shiki_roman"),
            Hotspot(id: "shiki_spicytuna", xRatio: 0.72, yRatio: 0.58, radius: 22, fragmentId: "shiki_spicytuna"),
        ],
        5: [
            Hotspot(id: "conversation_thought", xRatio: 0.42, yRatio: 0.50, radius: 30, fragmentId: "conversation_thought"),
            Hotspot(id: "conversation_photo",   xRatio: 0.60, yRatio: 0.62, radius: 22, fragmentId: "conversation_photo"),
        ],
        6: [
            Hotspot(id: "neighbor_thought", xRatio: 0.46, yRatio: 0.65, radius: 28, fragmentId: "neighbor_thought"),
            Hotspot(id: "neighbor_photo",   xRatio: 0.20, yRatio: 0.85, radius: 22, fragmentId: "neighbor_photo"),
            Hotspot(id: "neighbor_record",  xRatio: 0.50, yRatio: 0.40, radius: 30, fragmentId: "neighbor_record"),
        ],
        7: [
            Hotspot(id: "gazebo_thought",  xRatio: 0.47, yRatio: 0.42, radius: 25, fragmentId: "gazebo_thought"),
            Hotspot(id: "gazebo_photo",    xRatio: 0.50, yRatio: 0.58, radius: 22, fragmentId: "gazebo_photo"),
            Hotspot(id: "gazebo_receipt",  xRatio: 0.85, yRatio: 0.55, radius: 22, fragmentId: "gazebo_receipt"),
        ],
        8: [
            Hotspot(id: "walkback_thought", xRatio: 0.13, yRatio: 0.18, radius: 26, fragmentId: "walkback_thought"),
            Hotspot(id: "walkback_wood",    xRatio: 0.82, yRatio: 0.68, radius: 18, fragmentId: "walkback_wood"),
        ],
        9: [
            Hotspot(id: "firsthouse_thought", xRatio: 0.29, yRatio: 0.14, radius: 24, fragmentId: "firsthouse_thought"),
            Hotspot(id: "firsthouse_hearts",  xRatio: 0.51, yRatio: 0.14, radius: 22, fragmentId: "firsthouse_hearts"),
            Hotspot(id: "firsthouse_gift",    xRatio: 0.12, yRatio: 0.40, radius: 26, fragmentId: "firsthouse_gift"),
        ],
        10: [
            Hotspot(id: "princess_thought", xRatio: 0.38, yRatio: 0.55, radius: 28, fragmentId: "princess_thought"),
            Hotspot(id: "princess_photo",   xRatio: 0.72, yRatio: 0.72, radius: 22, fragmentId: "princess_photo"),
            Hotspot(id: "princess_dress",   xRatio: 0.48, yRatio: 0.42, radius: 20, fragmentId: "princess_dress"),
            Hotspot(id: "princess_bease",   xRatio: 0.75, yRatio: 0.55, radius: 25, fragmentId: "princess_bease"),
        ],
        11: [
            Hotspot(id: "hard_thought",    xRatio: 0.40, yRatio: 0.50, radius: 30, fragmentId: "hard_thought"),
            Hotspot(id: "hard_photo",      xRatio: 0.72, yRatio: 0.40, radius: 22, fragmentId: "hard_photo"),
            Hotspot(id: "hard_month6",     xRatio: 0.55, yRatio: 0.65, radius: 25, fragmentId: "hard_month6"),
        ],
        12: [
            Hotspot(id: "kids_audrey_thought", xRatio: 0.25, yRatio: 0.45, radius: 25, fragmentId: "kids_audrey_thought"),
            Hotspot(id: "kids_audrey_photo",   xRatio: 0.25, yRatio: 0.65, radius: 20, fragmentId: "kids_audrey_photo"),
            Hotspot(id: "kids_miles_thought",  xRatio: 0.75, yRatio: 0.45, radius: 25, fragmentId: "kids_miles_thought"),
            Hotspot(id: "kids_miles_photo",    xRatio: 0.75, yRatio: 0.65, radius: 20, fragmentId: "kids_miles_photo"),
            Hotspot(id: "kids_watching",        xRatio: 0.50, yRatio: 0.55, radius: 30, fragmentId: "kids_watching"),
        ],
        13: [
            Hotspot(id: "saintpaul_thought", xRatio: 0.50, yRatio: 0.12, radius: 28, fragmentId: "saintpaul_thought"),
            Hotspot(id: "saintpaul_photo",   xRatio: 0.14, yRatio: 0.82, radius: 22, fragmentId: "saintpaul_photo"),
            Hotspot(id: "saintpaul_dog",     xRatio: 0.61, yRatio: 0.70, radius: 22, fragmentId: "saintpaul_dog"),
        ],
        14: [
            Hotspot(id: "inverness_thought", xRatio: 0.45, yRatio: 0.50, radius: 30, fragmentId: "inverness_thought"),
            Hotspot(id: "inverness_photo",   xRatio: 0.65, yRatio: 0.30, radius: 22, fragmentId: "inverness_photo"),
        ],
        15: [
            Hotspot(id: "ending_thought",    xRatio: 0.50, yRatio: 0.50, radius: 30, fragmentId: "ending_thought"),
            Hotspot(id: "ending_photo",      xRatio: 0.50, yRatio: 0.72, radius: 22, fragmentId: "ending_photo"),
        ],
    ]

    static func forNode(_ nodeId: Int) -> [Hotspot] {
        all[nodeId] ?? []
    }
}
