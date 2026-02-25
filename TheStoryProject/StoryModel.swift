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
}

// MARK: - The Story
struct Story {
    static let nodes: [StoryNode] = [

        StoryNode(
            id: 0,
            narratorTag: "THE BOY",
            title: "The Porch",
            prose: "Night. A cigarette. Two people on a beat-up porch, talking longer than they meant to.",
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

        StoryNode(
            id: 1,
            narratorTag: "THE BOY",
            title: "The Kitchen",
            prose: "Cooking dinner. She moved through the kitchen. He didn't let her walk past without a kiss. She'd grabbed his butt first — earlier, without warning. Nobody said anything about any of it. Nobody had to.",
            choices: [
                StoryChoice(
                    text: "What were you making?",
                    response: "Honestly, neither of you remembers. That's not what that night was about."
                ),
                StoryChoice(
                    text: "Who moved first — really?",
                    response: "She did, that first time. He just made sure it kept happening."
                )
            ],
            theme: .warmAmber
        ),

        StoryNode(
            id: 2,
            narratorTag: "THE BOY",
            title: "The Conversation",
            prose: "There was a conversation that cut through everything. Not a fight — a reckoning. The pretending ended. It was mutual. Neither of them fell first. It crept up on both of them at the same time, and then suddenly it was just true.",
            choices: [
                StoryChoice(
                    text: "What was she feeling in that moment?",
                    response: "Relief, probably. The same thing he was feeling. Like something had been named that had always been true."
                ),
                StoryChoice(
                    text: "What was the first thing after?",
                    response: "They didn't talk about it much. They just moved forward. That was enough."
                )
            ],
            theme: .warmAmber
        ),

        StoryNode(
            id: 3,
            narratorTag: "HER BOY",
            title: "The Neighbor",
            prose: "Her apartment was a four-story walk-up. Top floor, of course. The bottom floor had a tenant — older, very slow, very chatty. If she reached the foyer first, you lost fifteen minutes. A brand new couple, and already they had strategy.",
            choices: [
                StoryChoice(
                    text: "Did you make it in time?",
                    response: "Barely. Always barely. That was part of the game."
                ),
                StoryChoice(
                    text: "Who spotted her first?",
                    response: "Both of them. At exactly the same moment. That's how you knew."
                )
            ],
            theme: .coolBlue
        ),

        StoryNode(
            id: 4,
            narratorTag: "HER BOY",
            title: "The First House",
            prose: "It was her idea. Her savings — closing costs, down payment, all of it — before he was in a financially responsible place in his life. He was a kid who had moved a lot. He didn't come from stability. And she just handed it to him. Not as a gift. As a we.",
            choices: [
                StoryChoice(
                    text: "What did you feel when you understood what she'd done?",
                    response: "Grateful in a way he couldn't say out loud. Like something had shifted in him permanently."
                ),
                StoryChoice(
                    text: "Did you ever tell her what it meant?",
                    response: "Not fully. She doesn't know the whole of it. She's reading it now."
                )
            ],
            theme: .warmAmber
        ),
        
        StoryNode(
            id: 5,
            narratorTag: "HER BOY",
            title: "The Gazebo",
            prose: "He planned it carefully. A gazebo on Lake Ontario — it's not there anymore. He put the ring on the wrong hand. He was that nervous. She didn't see it coming. She said yes. They walked to the end of the pier together, and then the sky opened.",
            choices: [
                StoryChoice(
                    text: "The wrong hand.",
                    response: "All that planning and his hands still shook. She noticed. She didn't say anything. She just smiled."
                ),
                StoryChoice(
                    text: "The walk back through the rain.",
                    response: "Soaked through. Newly engaged. Laughing. The universe apparently had opinions about the occasion."
                )
            ],
            theme: .tealRain
        ),
        
        
        StoryNode(
            id: 6,
            narratorTag: "HER BOY",
            title: "The Princess",
            prose: "During the wedding photos, in a nearby park, a small child pointed at her in her gown and asked his father who she was. The father said: that's a bride, she's getting married. The little boy yelled: She's not a bride, that's a princess. She heard it. Live. Unscripted.",
            choices: [
                StoryChoice(
                    text: "She heard it herself.",
                    response: "A stranger. A child. No reason to say anything beautiful. He couldn't have scripted it better if he'd tried."
                ),
                StoryChoice(
                    text: "What did you think when it happened?",
                    response: "That the kid was right. That he'd known that for a while. That it was nice to have a witness."
                )
            ],
            theme: .golden
        ),

        StoryNode(
            id: 7,
            narratorTag: "HER BOY",
            title: "Playa del Carmen",
            prose: "Before the hard chapter, there was this: a beach in Mexico, an adults-only resort, just the two of them. No agenda. No weight yet. Just sun and salt water and the uncomplicated version of themselves.",
            choices: [
                StoryChoice(
                    text: "What do you remember?",
                    response: "The beach. Her. The feeling that life was very good and very simple and you should probably hold onto that."
                ),
                StoryChoice(
                    text: "Did you know what was coming?",
                    response: "No. Nobody does. That's why you have to stay in the good moments when you're in them."
                )
            ],
            theme: .tealRain
        ),

        StoryNode(
            id: 8,
            narratorTag: "HER BOY",
            title: "The Hard Chapter",
            prose: "A few years in. Unexplained infertility. Treatment. Waiting. The kind of thing that isolates even two people who are close — because grief is private even when it's shared. There was a moment during this time that he has never told anyone. He was afraid he was going to lose her. And he knew it was his fault.",
            choices: [
                StoryChoice(
                    text: "What do you want her to know?",
                    response: "That staying was never a question. That she was braver than she knew. That he became someone different because of what they went through together."
                ),
                StoryChoice(
                    text: "How did you get through it?",
                    response: "Time. Patience. The stubborn, quiet decision to stay in it. Together."
                )
            ],
            theme: .deepViolet
        ),

        StoryNode(
            id: 9,
            narratorTag: "HER MAN",
            title: "Miles and Audrey",
            prose: "A boy and a girl. Miles is eleven. Audrey is nine. Two people who exist because of a porch and a cigarette and a conversation that went long into the night. Watching her become a mom changed how he saw her. She became someone new. He fell for that person too.",
            choices: [
                StoryChoice(
                    text: "What's the thing she does when they're struggling?",
                    response: "She knows. She always knows. She doesn't fix it — she just stays in it with them until it lifts. He has watched this more times than she knows."
                ),
                StoryChoice(
                    text: "Who does she remind you of — as a mom?",
                    response: "Nobody he'd ever seen before. That was the thing. She made it up as she went and it was exactly right."
                )
            ],
            theme: .warmAmber
        ),

        StoryNode(
            id: 10,
            narratorTag: "HER MAN",
            title: "The House They Sold",
            prose: "The right call. Mutual. And still — it hurt a little to let it go. Not the house. The kids when they were small. The particular version of life that lived inside those walls. He had made sure his children grew up in one place. She had made that possible.",
            choices: [
                StoryChoice(
                    text: "What do you miss most?",
                    response: "Miles and Audrey at that age. The specific smallness of them. The way the house held that."
                ),
                StoryChoice(
                    text: "Does she know what it meant — to give the kids that?",
                    response: "Not the full weight of it. She's reading it now."
                )
            ],
            theme: .warmAmber
        ),

        StoryNode(
            id: 11,
            narratorTag: "HER MAN",
            title: "What She Doesn't Know",
            prose: "She thinks she's ordinary. She's not. She deflects her own goodness — can't quite receive it when it's offered back to her. She saw something in him he didn't see yet. She loved him steadily until it changed him. His career, his ambition, his belief that he could become someone worth being — she is in all of it.",
            choices: [
                StoryChoice(
                    text: "What did she see that you didn't?",
                    response: "That he was worth the bet. He's spent a long time trying to prove her right."
                ),
                StoryChoice(
                    text: "Does she know she gave you safety?",
                    response: "She knows his background. She doesn't know what that word costs him to say. She knows now."
                )
            ],
            theme: .warmAmber
        ),

        StoryNode(
            id: 12,
            narratorTag: "HER MAN",
            title: "Safety",
            prose: "He was a kid who moved around. Who didn't have ground under him. Who didn't know what it felt like to stay somewhere long enough for it to become home. Then he stood on a porch one night and talked too long with a woman who had already decided to bet on him. And everything, slowly, changed.",
            choices: [
                StoryChoice(
                    text: "What is she, at her core?",
                    response: "Home. She is the reason he knows what that word means."
                ),
                StoryChoice(
                    text: "What do you want her to know — right now, reading this?",
                    response: "That she gave him something he didn't know he was looking for. That he sees it. That he has always seen it."
                )
            ],
            theme: .deepSpace
        ),

        StoryNode(
            id: 13,
            narratorTag: "HER MAN",
            title: "Fifty More Years",
            prose: "This is the life they built. Not stumbled into — built. Deliberately. Together. Four houses. Two kids. Every argument about tile. Every sprint up the stairs. Every night on a porch that turned into everything.\n\nHe's hoping for fifty more years.\n\nAt least.",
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
