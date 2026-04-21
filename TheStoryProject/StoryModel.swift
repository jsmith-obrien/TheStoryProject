import SwiftUI

// MARK: - Theme
struct NodeTheme {
    let backgroundColors: [Color]
    let glowColor: Color
    let textColor: Color
    let subtleTextColor: Color
    let accentColor: Color
}

// MARK: - Choice
struct StoryChoice {
    let text: String
    let response: String
}

// MARK: - Node
struct StoryNode: Identifiable {
    let id: Int
    let narratorTag: String
    let title: String
    let prose: String
    let choices: [StoryChoice]
    let theme: NodeTheme
}

// MARK: - Themes
extension NodeTheme {
    // Warm amber — porch, kitchen, early days
    static let warmAmber = NodeTheme(
        backgroundColors: [
            Color(red: 0.08, green: 0.04, blue: 0.01),
            Color(red: 0.14, green: 0.08, blue: 0.02),
            Color(red: 0.06, green: 0.03, blue: 0.01)
        ],
        glowColor: Color(red: 1.0, green: 0.65, blue: 0.2),
        textColor: Color(red: 1.0, green: 0.93, blue: 0.82),
        subtleTextColor: Color(red: 0.85, green: 0.74, blue: 0.58),
        accentColor: Color(red: 0.76, green: 0.56, blue: 0.30)
    )

    // Cool blue — the neighbor, office energy
    static let coolBlue = NodeTheme(
        backgroundColors: [
            Color(red: 0.05, green: 0.08, blue: 0.13),
            Color(red: 0.07, green: 0.12, blue: 0.20),
            Color(red: 0.04, green: 0.07, blue: 0.12)
        ],
        glowColor: Color(red: 0.4, green: 0.6, blue: 1.0),
        textColor: Color(red: 0.88, green: 0.93, blue: 1.0),
        subtleTextColor: Color(red: 0.65, green: 0.75, blue: 0.90),
        accentColor: Color(red: 0.45, green: 0.65, blue: 0.95)
    )

    // Deep violet — the hard chapter, Six Feet Under
    static let deepViolet = NodeTheme(
        backgroundColors: [
            Color(red: 0.06, green: 0.05, blue: 0.08),
            Color(red: 0.09, green: 0.07, blue: 0.12),
            Color(red: 0.05, green: 0.04, blue: 0.07)
        ],
        glowColor: Color(red: 0.65, green: 0.50, blue: 0.85),
        textColor: Color(red: 0.92, green: 0.88, blue: 0.96),
        subtleTextColor: Color(red: 0.68, green: 0.62, blue: 0.78),
        accentColor: Color(red: 0.60, green: 0.45, blue: 0.80)
    )

    // Teal rain — proposal, Lost flashback
    static let tealRain = NodeTheme(
        backgroundColors: [
            Color(red: 0.03, green: 0.07, blue: 0.12),
            Color(red: 0.05, green: 0.11, blue: 0.18),
            Color(red: 0.02, green: 0.06, blue: 0.10)
        ],
        glowColor: Color(red: 0.25, green: 0.65, blue: 0.85),
        textColor: Color(red: 0.85, green: 0.95, blue: 1.0),
        subtleTextColor: Color(red: 0.55, green: 0.75, blue: 0.90),
        accentColor: Color(red: 0.30, green: 0.70, blue: 0.90)
    )

    // Deep space — the ending
    static let deepSpace = NodeTheme(
        backgroundColors: [
            Color(red: 0.02, green: 0.03, blue: 0.08),
            Color(red: 0.04, green: 0.05, blue: 0.12),
            Color(red: 0.01, green: 0.02, blue: 0.06)
        ],
        glowColor: Color(red: 0.50, green: 0.50, blue: 0.90),
        textColor: Color(red: 0.88, green: 0.88, blue: 1.0),
        subtleTextColor: Color(red: 0.55, green: 0.55, blue: 0.80),
        accentColor: Color(red: 0.55, green: 0.55, blue: 0.90)
    )

    // Golden — wedding, triumphant
    static let golden = NodeTheme(
        backgroundColors: [
            Color(red: 0.10, green: 0.07, blue: 0.02),
            Color(red: 0.16, green: 0.11, blue: 0.03),
            Color(red: 0.08, green: 0.05, blue: 0.01)
        ],
        glowColor: Color(red: 1.0, green: 0.80, blue: 0.25),
        textColor: Color(red: 1.0, green: 0.96, blue: 0.85),
        subtleTextColor: Color(red: 0.88, green: 0.78, blue: 0.55),
        accentColor: Color(red: 0.90, green: 0.72, blue: 0.30)
    )

    // Highland mist — Inverness, Scotland, moody greens
    static let highlandMist = NodeTheme(
        backgroundColors: [
            Color(red: 0.04, green: 0.06, blue: 0.05),
            Color(red: 0.07, green: 0.10, blue: 0.08),
            Color(red: 0.03, green: 0.05, blue: 0.04)
        ],
        glowColor: Color(red: 0.45, green: 0.65, blue: 0.50),
        textColor: Color(red: 0.88, green: 0.94, blue: 0.88),
        subtleTextColor: Color(red: 0.62, green: 0.75, blue: 0.65),
        accentColor: Color(red: 0.50, green: 0.70, blue: 0.55)
    )
}

// MARK: - The Story
struct Story {
    static let nodes: [StoryNode] = [

        // ─── NODE 0: THE PORCH ───
        StoryNode(
            id: 0,
            narratorTag: "THE BOY",
            title: "The Porch",
            prose: "Night. A porch light. A cigarette. Two people standing closer than strangers needed to, talking longer than they meant to.",
            choices: [
                StoryChoice(
                    text: "The way she talked.",
                    response: "Like she wasn't performing for anyone. Like she'd already decided you were safe. You weren't used to that."
                ),
                StoryChoice(
                    text: "You didn't want the cigarette to end.",
                    response: "Just a porch. Just a night. Just two people standing closer than strangers needed to. You knew you'd remember it."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 1: THE HOUSE ───
        StoryNode(
            id: 1,
            narratorTag: "THE BOY",
            title: "The House",
            prose: "They lived in the same house. Her ex was the roommate. They texted each other from the same room — phones hidden, smiling at their screens like teenagers. As if nobody could see. It was dumb and obvious and neither of them cared.",
            choices: [
                StoryChoice(
                    text: "Did anyone notice?",
                    response: "Everyone noticed. They were the last to admit it. That's how it always works."
                ),
                StoryChoice(
                    text: "How long did the pretending last?",
                    response: "Too long and not long enough. The pretending was its own kind of fun."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 2: THE KITCHEN ───
        StoryNode(
            id: 2,
            narratorTag: "THE BOY",
            title: "The Kitchen",
            prose: "Cooking dinner together. She kept finding reasons to move around him. He kept finding reasons to be in her way. Nobody said anything about any of it. Nobody had to.",
            choices: [
                StoryChoice(
                    text: "What were you making?",
                    response: "Falafel. She said it sounded like rabbit food. She ate it anyway."
                ),
                StoryChoice(
                    text: "Was it obvious?",
                    response: "To them? Yes. To anyone else in the house? Probably also yes."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 3: THE HALLWAY ───
        StoryNode(
            id: 3,
            narratorTag: "THE BOY",
            title: "The Hallway",
            prose: "She'd grabbed his butt earlier — without warning, without context, without apology. Later she was walking past him in the hallway leading to the kitchen. It was narrow. He was supposed to move. He didn't move.",
            choices: [
                StoryChoice(
                    text: "What happened?",
                    response: "He kissed her. In the hallway. With plenty of room to let her pass. He didn't let her pass."
                ),
                StoryChoice(
                    text: "Who moved first — really?",
                    response: "She did, earlier. He just made sure it kept happening."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 4: SHIKI ───
        StoryNode(
            id: 4,
            narratorTag: "HER BOY",
            title: "Shiki",
            prose: "First date. A Japanese hole-in-the-wall called Shiki. Eight tables, a sushi bar, no sign anyone would notice. Nobody knew about it until they did, and then they didn't go anywhere else. He wanted her to like it. He wanted her to think he was cultured. He wanted to pay for it without flinching.",
            choices: [
                StoryChoice(
                    text: "What did you order?",
                    response: "The sushi and sashimi combo. It came out on a wooden boat. A ridiculous amount of fish. She went straight for the spicy tuna. Kept going back to it."
                ),
                StoryChoice(
                    text: "Did you pay?",
                    response: "Yes. Quietly. Never said a word about whether I was sure I could."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 5: THE CONVERSATION ───
        StoryNode(
            id: 5,
            narratorTag: "THE BOY",
            title: "The Conversation",
            prose: "She asked what they were. In the small eat-in kitchen, just the two of them. He was sure she was about to say she wanted something casual — because that's what every girl told him. He was already rehearsing how to act like he was fine with it.",
            choices: [
                StoryChoice(
                    text: "What did she say?",
                    response: "White picket fence. And 2.4 kids. He just stood there. Nobody had ever said that to him before. He said: that's what I want too."
                ),
                StoryChoice(
                    text: "What did it feel like after?",
                    response: "Relief. Like something had been named that was already true. Like someone finally wanted the same thing he wanted."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 6: THE NEIGHBOR ───
        StoryNode(
            id: 6,
            narratorTag: "HER BOY",
            title: "The Neighbor",
            prose: "Her apartment was a four-story walk-up. Top floor, of course. The ground floor had a tenant — older, very slow, very chatty. If she reached the foyer first, you lost fifteen minutes. A brand new couple, and already they were a team. A terrible, chaotic, uncoordinated team.",
            choices: [
                StoryChoice(
                    text: "Did you make it in time?",
                    response: "Sometimes. Park the car, collect everything, sprint for the door. No plan. No strategy. Pure chaos every single time. They lost more than they won."
                ),
                StoryChoice(
                    text: "Do you still talk about her?",
                    response: "All the time. She became part of the mythology. The origin story of them as a unit."
                )
            ],
            theme: .coolBlue
        ),

        // ─── NODE 7: THE GAZEBO ───
        StoryNode(
            id: 7,
            narratorTag: "HER BOY",
            title: "The Gazebo",
            prose: "He planned it carefully. A gazebo on Lake Ontario. The weather had other ideas — they ended up at a mall restaurant first, waiting it out. When the rain eased to a drizzle, they went to the gazebo. She was turning away. He got on one knee. He was shaking so hard he put the ring on the wrong hand.",
            choices: [
                StoryChoice(
                    text: "The wrong hand.",
                    response: "All that planning and his hands still shook. She said yes. She didn't notice the hand. He thinks. He hopes."
                ),
                StoryChoice(
                    text: "The walk back through the rain.",
                    response: "They walked to the end of the pier. It was drizzling when they started. By the time they turned around, it was a Great Lake downpour. Big, fat rain. They went home, got high, took a nap, and went out with friends. Patrick stole a plank from The Chill Room at The Old Toad, emblazoned 5/11/08. They still have it."
                )
            ],
            theme: .tealRain
        ),

        // ─── NODE 8: THE WALK BACK ───
        StoryNode(
            id: 8,
            narratorTag: "HER BOY",
            title: "The Walk Back",
            prose: "They walked back along the pier. She kept looking at her hand. He could see the whole wedding playing behind her eyes already — dress, rings, cake, the works. The drizzle turned into a downpour before they made it off the pier. Neither of them hurried.",
            choices: [
                StoryChoice(
                    text: "What was she thinking?",
                    response: "The whole wedding, start to finish. She was already there. She's always been good at that."
                ),
                StoryChoice(
                    text: "The wood in the water.",
                    response: "A piece of driftwood, floating past the pier. Later that night Patrick lifted a plank from The Chill Room at The Old Toad — emblazoned 5/11/08, a gift to remember for all time. They still have it."
                )
            ],
            theme: .tealRain
        ),

        // ─── NODE 9: THE FIRST HOUSE ───
        StoryNode(
            id: 9,
            narratorTag: "HER BOY",
            title: "The First House",
            prose: "Elise bought their first house. He signed where she pointed, thought bubble of numbers he didn't have, watching her light up across the table. He was excited and humbled and terrified. A welfare kid doesn't picture himself at a closing. She handed him a life he couldn't have bought himself.",
            choices: [
                StoryChoice(
                    text: "What it meant.",
                    response: "Stability. He'd never had it. Not for a single year of his childhood. She put his name on a deed before he'd earned it, and trusted he'd grow into it. He's been trying to repay that since."
                ),
                StoryChoice(
                    text: "The promise he made.",
                    response: "That he'd make it beautiful. That he'd make her proud. That whatever this house became, it'd be something she could point to and feel safe inside. He kept that one."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 10: THE PRINCESS ───
        StoryNode(
            id: 10,
            narratorTag: "HER BOY",
            title: "The Princess",
            prose: "During the wedding photos, in a nearby park, a small child pointed at her in her gown and told his father: that's not a bride — that's a princess. A stranger's kid. No reason to say anything. He just saw what he saw.",
            choices: [
                StoryChoice(
                    text: "She heard it.",
                    response: "Live. Unscripted. A child who didn't know her and had no reason to say anything beautiful. He couldn't have scripted it better if he'd tried."
                ),
                StoryChoice(
                    text: "What were you thinking during the ceremony?",
                    response: "That he couldn't believe this was actually happening. That marrying her was the easiest decision he'd ever made. And that he was terrified — not of the commitment. Of the crowd. Every single person looking at him."
                ),
                StoryChoice(
                    text: "Who planned all of this?",
                    response: "She did. Every piece of it. Venue, dress, flowers, food, seating, the photos, the vows, the after — all of it. He showed up in a suit. She built the entire day around them and he just stood there and got to marry her. He'll never not be grateful for that."
                )
            ],
            theme: .golden
        ),

        // ─── NODE 11: THE HARD CHAPTER ───
        StoryNode(
            id: 11,
            narratorTag: "HER BOY",
            title: "The Hard Chapter",
            prose: "Eighteen months trying to conceive. Doctors couldn't determine a cause. Month after month of hope and disappointment with no answers and nothing to point at or fix. It consumed everything. Caused grief, stress, conflict. Six months of IUI — the last option before something else. Conceived on the sixth month. The last try.",
            choices: [
                StoryChoice(
                    text: "What do you want her to know?",
                    response: "That staying was never a question. That she was braver than she knew. That he became someone different because of what they went through together."
                ),
                StoryChoice(
                    text: "How did you get through it?",
                    response: "He was hostile to every doctor. He was angry all the time. But he kept showing up. That's all he knew how to do. And then it worked. And he didn't believe it at first."
                )
            ],
            theme: .deepViolet
        ),

        // ─── NODE 12: THE KIDS ───
        StoryNode(
            id: 12,
            narratorTag: "HER MAN",
            title: "The Kids",
            prose: "Audrey came first. January 2015. She handed him a pregnancy test with two lines. After eighteen months of trying. Two lines. His best friend happened to be in town — he got to tell him hours later.\n\nMiles came second. December 2016. They expected another long stretch. It took two months of not really trying but not really stopping. He thought he had longer to enjoy being a family of three.",
            choices: [
                StoryChoice(
                    text: "The two lines.",
                    response: "After everything. After eighteen months. Two lines on a test. He couldn't speak."
                ),
                StoryChoice(
                    text: "Two months.",
                    response: "He was ready for another year and a half. He had prepared himself for the endurance again. It took two months. That was fast."
                )
            ],
            theme: .warmAmber
        ),

        // ─── NODE 13: SAINT PAUL ───
        StoryNode(
            id: 13,
            narratorTag: "HER MAN",
            title: "Saint Paul",
            prose: "4161 Saint Paul Blvd. Five bedrooms. Built in 1929. A kid on each side, a dog at their feet. Standing in front of a house that would have seemed impossible from that eat-in kitchen. She asked for a white picket fence and 2.4 kids. She got exactly what she ordered.",
            choices: [
                StoryChoice(
                    text: "Down to the decimal.",
                    response: "Two kids and one all-black dog. The .4 kid. He counts."
                ),
                StoryChoice(
                    text: "The white picket fence.",
                    response: "They don't actually have one. But she asked. And everything else — every single thing — she got."
                )
            ],
            theme: .golden
        ),

        // ─── NODE 14: INVERNESS ───
        StoryNode(
            id: 14,
            narratorTag: "HER MAN",
            title: "Inverness",
            prose: "Scotland. The Highlands. Inverness Castle on the hill, the River Ness below, moody sky above. Four figures walking along the water — two tall, two small. Five thousand miles from Saint Paul Blvd. The adventure didn't end when they got the house and the kids. They took the whole operation overseas.",
            choices: [
                StoryChoice(
                    text: "What were you thinking, standing there?",
                    response: "That he could live here. Not because of the castle or the river. Because they were with him. Anywhere they are could be home."
                ),
                StoryChoice(
                    text: "Was the adventure what you expected?",
                    response: "It was better. It was proof that the life they built isn't a place — it's the four of them. They carry it with them."
                )
            ],
            theme: .highlandMist
        ),

        // ─── NODE 15: THE ENDING ───
        StoryNode(
            id: 15,
            narratorTag: "HER MAN",
            title: "The Ending",
            prose: "This is the life they built. Not stumbled into — built. Deliberately. Together. Every sprint up the stairs. Every argument about tile. Every night on a porch that turned into everything.\n\nI don't know what's out there. Fifty more years to find out. With you.",
            choices: [
                StoryChoice(
                    text: "← That's the whole story.",
                    response: "Almost."
                )
            ],
            theme: .deepSpace
        )
    ]
}
