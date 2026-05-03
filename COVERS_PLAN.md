# COVERS_PLAN.md
## The Story Project — Front & Back Cover Plan

A planning doc, not an implementation spec. Captures concepts, sketches, technical
constraints, and open questions for the front and back covers. Bring this back when
ready to build.

---

## 1. Core Behavior (Joshua's brief)

- Cover opens **portrait**. Looks like a real book closed on a shelf.
- Tap to open → device transitions to **landscape**, book interior begins.
- Back cover, reached after the final spread, contains:
  - A photo of the author (Joshua)
  - Hidden links / easter eggs, including one to a **Dr. O'Mari clone**

Everything else below is proposal + questions.

---

## 2. The Open Animation (the magic moment)

This is the first thing Elise sees. It needs to feel like opening a real keepsake book.

### Technical reality
- iOS/iPadOS 16+: `UIWindowScene.requestGeometryUpdate(.iOS(...))` can force-rotate
  the device. So we *can* drive the rotation programmatically — no "please rotate"
  prompt needed.
- App `Info.plist` must declare both portrait and landscape supported.
- App is **portrait-locked** until the cover is tapped. After tap → landscape-locked.
  After hitting back cover or "closing" gesture → portrait-locked again.

### Proposed sequence
1. Cover sits in portrait. Title, illustration, subtle ambient shimmer on gold foil.
2. Tap anywhere on the cover.
3. Cover lifts from the right edge in a 3D book-open animation (CATransform3D, ~0.6s).
4. As the cover lifts past ~70°, fire `requestGeometryUpdate` to landscape.
5. Cover finishes opening flat onto the left page; right page is the dedication or
   spread 0.
6. From here, normal page-curl navigation takes over.

### Alternative: simpler, just as good
Tap → fade/zoom from portrait cover into landscape spread 0, with a sound effect of
a book opening. Less ambitious, no 3D matrix math, still magical.

**Question 2.1** — Full 3D book-open animation, or simpler tap-and-rotate?
**Question 2.2** — Is there a sound effect when the book opens? (paper, leather creak,
nothing?)
**Question 2.3** — How does she "close" the book? Page-curl past the back cover?
Two-finger pinch? Dedicated close button? Or does it just stay open until she
backgrounds the app?

---

## 3. Front Cover — Concept Sketches

Four directions, ordered from most "literary novel" to most "personal artifact."

### Concept A — Embossed Hardcover (literary classic)

Leather-bound look. Embossed gold-foil title. Single iconic illustration centered.
Feels permanent, weighty, "this is a real book."

```
 ┌─────────────────────────────────┐
 │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ │  <- deep navy / oxblood leather texture
 │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ │
 │  ░░                            ░░│
 │  ░░     ╔═══════════════╗      ░░│  <- thin gold double-rule frame
 │  ░░     ║               ║      ░░│
 │  ░░     ║   THE STORY   ║      ░░│  <- embossed gold serif, all caps
 │  ░░     ║       OF      ║      ░░│
 │  ░░     ║      US       ║      ░░│
 │  ░░     ║               ║      ░░│
 │  ░░     ║   ┌───────┐   ║      ░░│
 │  ░░     ║   │ ICON  │   ║      ░░│  <- single small illustration
 │  ░░     ║   │       │   ║      ░░│     (porch? gazebo? tree? ring?)
 │  ░░     ║   └───────┘   ║      ░░│
 │  ░░     ║               ║      ░░│
 │  ░░     ║  joshua o'b   ║      ░░│  <- small, lowercase, under icon
 │  ░░     ║               ║      ░░│
 │  ░░     ╚═══════════════╝      ░░│
 │  ░░                            ░░│
 │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░ │
 └─────────────────────────────────┘
```

### Concept B — Storybook Picture Book (warm, illustrated)

Matches the annotation/spread aesthetic. Full-bleed illustration, hand-drawn title
across the top. Like a Maurice Sendak or a children's-book anniversary edition.

```
 ┌─────────────────────────────────┐
 │  T h e   S t o r y   o f   U s   │  <- hand-lettered, slightly imperfect
 │                                  │
 │  ╭────────────────────────────╮  │
 │  │ ▓▓▓▓▓▓▓▓▓▓ sky ▓▓▓▓▓▓▓▓▓▓▓ │  │
 │  │                             │  │
 │  │     porch + two figures     │  │  <- the porch scene reframed,
 │  │     ▓▓▓▓▓▓▓▓ silhouetted    │  │     warm amber, the cigarettes
 │  │     ▓▓▓ █ ▓▓▓▓ █ ▓▓▓▓▓▓     │  │
 │  │     ▓▓▓ ▓ ▓▓▓▓ ▓ ▓▓▓▓▓▓     │  │
 │  │     ▒▒▒▒▒▒▒▒ porch ▒▒▒▒▒▒    │  │
 │  │                             │  │
 │  │     ░░░░░ tiny dog ░░░░░    │  │  <- the .4 kid waiting at her feet
 │  ╰────────────────────────────╯  │
 │                                  │
 │       written and drawn by       │
 │         Joshua O'Brien           │
 │                                  │
 │            for Elise             │  <- small dedication on the cover
 └─────────────────────────────────┘
```

### Concept C — Personal Artifact (scrapbook / journal)

Looks like a personal journal she might find on a shelf. Aged paper texture, masking
tape, a polaroid taped to the front, hand-printed title. Foreshadows the annotation
system inside.

```
 ┌─────────────────────────────────┐
 │ ░░░░░░░░ aged kraft paper ░░░░░ │
 │ ░░                            ░░ │
 │ ░░       ▓▓▓ tape ▓▓▓         ░░ │  <- masking tape strip, slightly skewed
 │ ░░    ┌──────────────┐         ░░ │
 │ ░░    │ POLAROID:    │         ░░ │  <- a real(ish) polaroid of the two
 │ ░░    │  ┌────────┐  │         ░░ │     of them, faded, taped corners
 │ ░░    │  │ photo  │  │         ░░ │
 │ ░░    │  │        │  │         ░░ │
 │ ░░    │  └────────┘  │         ░░ │
 │ ░░    │              │         ░░ │
 │ ░░    │  Elise + me  │         ░░ │  <- handwritten polaroid caption
 │ ░░    └──────────────┘         ░░ │
 │ ░░                            ░░ │
 │ ░░    The Story of Us         ░░ │  <- handwritten/marker title
 │ ░░    ─────────────────       ░░ │
 │ ░░    a book for Elise        ░░ │
 │ ░░    by Joshua,  '08–'26     ░░ │  <- date range = relationship arc
 │ ░░                            ░░ │
 └─────────────────────────────────┘
```

### Concept D — Modernist Minimal

A single perfect symbol on a flat color field. Title set in elegant modern serif,
small. Confident, restrained, very high-end-press feeling. Lets the inside surprise.

```
 ┌─────────────────────────────────┐
 │                                  │
 │                                  │
 │                                  │
 │                                  │
 │                                  │
 │              ╭───╮              │   <- single line-art icon, centered
 │              │ ◯ │              │      (ring? gazebo silhouette? two
 │              ╰───╯              │       chairs on a porch?)
 │                                  │
 │                                  │
 │         the story of us          │   <- small, lowercase serif
 │                                  │
 │                                  │
 │            j. o'brien            │
 │                                  │
 │                                  │
 │                                  │
 └─────────────────────────────────┘
```

### Joshua's gut check
- Concept A — feels formal, maybe too "wedding album."
- **Concept B** — strongest match for the inside; "warm amber" theme on the porch
  scene is already the visual anchor of node 0. Good continuity.
- **Concept C** — strongest "this is for *you*" feeling; foreshadows annotations.
- Concept D — beautiful but cool; might read as too detached for an emotional gift.

**Question 3.1** — Which direction feels right? B and C can blend (illustrated cover
with a polaroid taped to it).
**Question 3.2** — What's the title? "The Story of Us" is placeholder — do you want
something more specific? ("For Elise," "The Long Story," "Fifty More Years," "1908 to
2108," etc.)
**Question 3.3** — Subtitle or dedication line on cover? "for Elise," "a book for
the four of us," "—and the dog—," etc.
**Question 3.4** — Author byline: "Joshua O'Brien," "Joshua," "Her Boy," or unsigned?
**Question 3.5** — What's the **single illustration** if we go A/B/D?
  - Porch (where it began)
  - Gazebo (proposal)
  - Picket fence
  - Engagement Wood (the plank from Old Toad)
  - The tree from the 2108 ending
  - Two empty porch chairs
  - The black dog
  - A silhouette of two people walking
**Question 3.6** — Is there a **spine**? On iPad it's screen real estate, but a
visible spine on the closed-book view sells the artifact. Probably yes.

---

## 4. The Spine (closed-book detail)

If the closed book on the cover has visible thickness, the spine adds enormous
craft-feel. Could even be where the date range / volume number lives.

```
  ╔═╦══════════════════════════════╗
  ║▓║                              ║
  ║▓║     <front cover here>       ║
  ║▓║                              ║
  ╚═╩══════════════════════════════╝
   ↑
   spine: thin strip down left edge,
   "the story of us · o'brien · vol. 1"
   running vertically, gold on dark
```

**Question 4.1** — Show a spine? Yes/no.
**Question 4.2** — If yes, what's on it? (title repeat, year, "vol. 1," nothing)

---

## 5. Back Cover — Concept

The back cover is reached by **page-curling past the final spread** (or past the
hidden 2108 spread, depending on §15 of the brief). It's the last beat of the
experience and the home of all easter eggs.

### Anatomy

```
 ┌─────────────────────────────────────────────────────────────┐
 │                                                              │
 │   ┌──────────┐    "The most specific love story I've        │
 │   │  AUTHOR  │     ever lived in." — Audrey, age 11 ★★★★★   │  <- fake blurbs
 │   │  PHOTO   │                                                │     (kids/dog)
 │   │  (you)   │    "He kept the dog out of it, mostly."       │
 │   │          │     — Miles, age 9                             │
 │   └──────────┘                                                │
 │                   "Woof." — The Dog                            │
 │   Joshua O'Brien                                               │
 │   lives in [city]                                              │
 │   with his wife Elise,                                         │
 │   their two kids, and                                          │
 │   the .4 kid.                                                  │
 │                                                                │
 │   ─────────────────────────────────────────────────────────   │
 │                                                                │
 │   ╔══════════════════╗     ┌──────────────┐                   │
 │   ║   ▓▓ BARCODE ▓▓  ║     │   ISBN-ish   │                   │
 │   ║   ▓ ▓ ▓▓▓ ▓ ▓▓▓  ║     │ 978-LV-2108  │                   │
 │   ╚══════════════════╝     └──────────────┘                   │
 │                                                                │
 │                   [hidden link region — see §6]                │
 │                                                                │
 └────────────────────────────────────────────────────────────────┘
```

### Author photo
- Real photo of Joshua, treated to look like a back-cover author headshot
  (B&W? sepia? full color? small frame?).
- **Question 5.1** — Photo style: B&W headshot, color casual, polaroid-style, or
  hand-drawn portrait?
- **Question 5.2** — Single photo or a small "about the author" cluster (you + dog,
  you + kids)?

### Author bio
- Short, written in third person but with the same voice as margin notes — wry,
  specific, true. ("Joshua lives in [city] with his wife Elise, two kids, a black
  dog, and a stack of Blu-rays he is slowly converting." or whatever rings true.)
- **Question 5.3** — Want a bio? What does it say? Tone: earnest, funny, both?

### Fake blurbs
- Pull-quotes "from" the kids, the dog, family. Source of huge charm if done right.
- **Question 5.4** — Include blurbs? From whom? (Audrey, Miles, Bease, the dog,
  fictional review sources like "The Saint Paul Review")

---

## 6. Hidden Links on the Back Cover

This is where the easter eggs live. Joshua specifically called out:

- **Dr. O'Mari clone** (one of the links)
- Other hidden links (TBD)

### Where do hidden links hide?

Tapping the visible elements on the back cover triggers hidden experiences. Each
element should look like a normal book-cover element so nothing screams "tap me"
except the ones she discovers.

| Element                     | Hidden link target                          |
|-----------------------------|---------------------------------------------|
| The barcode                 | **Dr. O'Mari** (game launches)              |
| The ISBN                    | Hidden text — secret final note from you    |
| Author photo                | A short video / animated GIF / voice memo   |
| A blurb (specific one)      | The full fake "review" expanded             |
| Publisher logo (if added)   | Credits / colophon                          |
| Year on copyright line      | Timeline view of all the dates in the book  |
| A single dot in the bio     | Another hidden polaroid                     |

### Why the barcode for Dr. O'Mari?
A barcode is gridded, pill-shaped, looks like Dr. O'Mari tablets. Visual joke.
Tapping it could even animate the bars falling into a Dr. O'Mari playfield.

### The Dr. O'Mari clone
- **Native SwiftUI implementation** (per your "no web apps" rule). Not WKWebView.
- Standalone view presented modally over the back cover.
- Classic mechanics: virus clearing, three-color pills, gravity, combos.
- **Question 6.1** — Why Dr. O'Mari specifically? (personal callback? something the
  two of you played? a kid favorite? — this should be captured in a margin note
  somewhere too if so)
- **Question 6.2** — Theme: faithful NES Dr. Mario palette, or re-themed to match
  the book (warm amber tablets, polaroid playfield)?
- **Question 6.3** — Score saving? High-score persisted? Shared with Elise via
  some "she beat your score" beat?
- **Question 6.4** — Music? Original "Fever" / "Chill" tracks are copyrighted —
  need original chiptune. Skip music? Original composition?
- **Question 6.5** — Game over → back to back cover, or unlocks something else?
- **Question 6.6** — Difficulty levels? Default level? First-time-player tutorial?

### Other hidden link candidates (brainstorm)
- Voice memo from you reading the dedication
- A video of the kids saying hi
- A "lost chapter" — extra spread that didn't make the main book
- A song that means something to you two
- A photo gallery — actual photos from real moments behind each spread
- A second mini-game (Tetris? Snake?) — but Dr. O'Mari alone is probably enough
- The original text of your wedding vows
- A timer counting down from now to 2108

**Question 6.7** — How many hidden links total? (1 = just Dr. O'Mari; 3 = manageable;
7 = matches the chakra-like layered feel of the book itself)
**Question 6.8** — Should hidden links unlock progressively, or all be available
on first visit to the back cover?
**Question 6.9** — Any indicator that hidden links exist, or is discovery part of
the gift? (the annotation system inside trains her to tap things — by the time
she reaches the back cover she's already a tap-explorer)

---

## 7. The Closing Loop

After the back cover, what happens?

- Curl the back cover → device rotates back to portrait → shows the **closed book**
  again. Loop complete.
- Or: closing gesture from anywhere returns to portrait closed-book view.
- Or: back cover is the end, app stays there.

**Question 7.1** — Should reaching the back cover feel like an ending or a
re-entry? (The book stays "open" on her shelf forever, or it closes and she has to
re-open it next time.)
**Question 7.2** — Persisted state: does the app remember she finished, and offer
to jump to a specific spread on next open? Or always start at the cover?

---

## 8. Technical Build Notes

For the future-Joshua / future-Claude that picks this up:

- **Rotation control**: `UIWindowScene.requestGeometryUpdate(.iOS(interfaceOrientations:))`
  in iOS 16+. Need to update `Info.plist` supported orientations and gate via a
  `@State` flag in the root view.
- **Cover view**: new SwiftUI view, e.g. `FrontCoverView.swift`. Composes with a new
  root container that decides cover-vs-book.
- **Open animation**: `Animation.easeInOut` with a `RotationEffect3D` and a
  `.rotation3DEffect` along the y-axis. Optional `Metal`-backed page-flip if we
  want it really nice — but stock SwiftUI 3D is probably enough.
- **Back cover**: another standalone view. The page curl controller needs to know
  it's "the last page" so the curl gesture from spread N+1 reaches it instead of
  bouncing.
- **Dr. O'Mari module**: own folder, e.g. `DrOMari/`. Self-contained. Sprites can be
  SwiftUI shapes (rounded rectangles for pills, circles for viruses). No assets
  required.
- **Hidden link routing**: small enum + switch in `BackCoverView` mapping tappable
  element IDs to a sheet/fullscreen-cover destination.
- **Persistence**: extend `DiscoveryState` with `coverOpened`, `backCoverReached`,
  `drOMariHighScore`, `hiddenLinksFound: Set<String>`.

---

## 9. Risks / Things to Watch

- **Force-rotate UX**: if the user is holding the iPad in landscape already and
  taps a portrait cover, do we rotate the *content* and not the *device*? Need to
  detect current device orientation and skip the rotation step gracefully.
- **Page curl + cover**: `UIPageViewController` with `.pageCurl` might fight with a
  custom cover view. Consider whether the cover sits *outside* the page controller
  (a wrapper view that contains both) vs. *inside* it as page index 0.
- **Dr. O'Mari scope creep**: it's a real game. Easy to spend a week on this alone.
  Time-box it. Minimum: 1 level, 3 colors, scoring, game-over screen.
- **Copyright**: the name "Dr. O'Mari" is our own — mechanics aren't copyrightable,
  and the name and visual style are original. Make the palette our own (warm amber,
  book-matched) and there's no trade-dress issue.
- **Author photo**: where does the file live? Asset catalog. Pick one and commit
  it; this is a one-time decision.

---

## 10. Master Question List (for Joshua to answer)

When you come back with credits, just paste your answers under each. We can build
straight from this.

### Open / rotate
- [ ] **2.1** Full 3D book-open animation, or simpler tap-and-rotate?
- [ ] **2.2** Sound effect on open? (paper, leather creak, none)
- [ ] **2.3** How does she close the book? (curl past back cover / pinch / button)

### Front cover
- [ ] **3.1** Which concept? (A=embossed, B=storybook, C=scrapbook, D=minimalist,
      or hybrid)
- [ ] **3.2** Title? (placeholder: "The Story of Us")
- [ ] **3.3** Subtitle / dedication on cover?
- [ ] **3.4** Author byline phrasing?
- [ ] **3.5** Single iconic illustration (porch, gazebo, fence, tree, dog, etc.)?
- [ ] **3.6** Visible spine? Yes/no.
- [ ] **4.1** Spine yes/no (dup of 3.6)
- [ ] **4.2** Spine text content if yes

### Back cover
- [ ] **5.1** Author photo style (B&W / color / polaroid / drawn portrait)
- [ ] **5.2** One photo or several
- [ ] **5.3** Author bio yes/no, what does it say
- [ ] **5.4** Fake blurbs yes/no, from whom

### Hidden links
- [x] **6.1** Elise loves Dr. Mario — that's the whole reason. Margin note on the back cover can reference it.
- [ ] **6.2** Faithful NES theme or re-themed to the book?
- [ ] **6.3** High-score persistence? Shared / competitive beat with Elise?
- [ ] **6.4** Music? Original chiptune or silent?
- [ ] **6.5** Game-over behavior (back to cover / unlocks something)
- [ ] **6.6** Difficulty levels / starting level / tutorial
- [ ] **6.7** How many total hidden links (1 / 3 / 7)
- [ ] **6.8** Progressive unlock vs. all available
- [ ] **6.9** Indicator that hidden content exists, or pure discovery?

### Closing loop
- [ ] **7.1** Back-cover-as-ending vs. loop-to-cover
- [ ] **7.2** Persistent "resume" or always-start-at-cover

---

## 11. Concept Recommendation (single best path)

If forced to pick a single path right now:

- **Front cover**: **Concept B + C blend.** Storybook illustrated cover (warm amber
  porch silhouette, the .4 kid at the feet) with a single small polaroid taped to
  the upper-left corner. Hand-lettered title across the top. Gold-foil dedication
  "for Elise" pressed into the bottom margin. Visible spine running down the left
  edge with the title in tiny gold serif.
- **Open animation**: 3D book-open with auto-rotate to landscape. Soft paper sound.
- **Back cover**: aged paper. Color polaroid-framed photo of you, top-left. Three
  fake blurbs (Audrey, Miles, the dog). Short funny-but-true bio. Barcode and
  ISBN bottom-right. **Three hidden links**: barcode → Dr. O'Mari (game launches),
  ISBN → secret final note, author photo → voice memo of you reading the dedication.
- **Closing**: back cover curl returns to portrait closed-book view; persist
  "completed" state so a small ribbon bookmark appears on the closed cover after
  first read-through.

This balances ambition with shippable scope. Strong recommendation; easily
overridden once you answer the questions.
