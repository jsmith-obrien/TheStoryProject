# PROJECT_BRIEF.md
## The Story Project — "The Story of Us"

---

## 1. Overview

A surprise personal gift app for Elise from Joshua: an interactive, illustrated "book" telling the story of their relationship from first meeting through present-day life together. Audience of one. Original SwiftUI Canvas illustrations throughout (no third-party art, no copyright exposure). Hidden layers of memory, photography, and internal-monologue annotation live inside a deliberately bookish reading experience.

Joshua tests. Claude Code builds. This brief is the source of truth.

---

## 2. Platform & Form Factor

- **Target OS:** iPadOS 17+
- **Primary device:** iPad Mini (landscape, locked)
- **Secondary support:** scales cleanly to larger iPads; no phone target
- **Build environment:** Xcode on Mac Studio (macOS Tahoe), SwiftUI
- **Previous target:** macOS. That target is **retired.** The UIKit page curl we need only exists on iPadOS, and an iPad Mini is a better emotional fit for a "keepsake book" than a Mac window. Any existing macOS-only project configuration needs to be migrated to an iPadOS target. SwiftUI view code and Canvas illustration code port directly; project settings, gestures, and any AppKit-specific bits do not.

---

## 3. Core Architecture: The Book

The app is a book. Linear. Left to right. Page by page.

The previous **hub-and-spoke architecture is retired.** Specifically:

- `HouseHubView.swift` and the 13-window hotspot plan — not shipping
- House visual-warming progression (sky shift, dog appearing, fence drawing in) — not shipping
- Per-scene TV-show-themed atmospheric color palettes — did not pan out across all scenes; retired without regret
- Front-door completion screen as designed — replaced by the book's final spread

What's preserved from the prior architecture: all story content, all hidden-layer content, the narrator tag progression, `DiscoveryState`, and the spirit of a completion-gated ending (now a hidden final spread rather than a door).

---

## 4. Layout: The Two-Page Spread

The fundamental unit is a **spread**, not a scene.

- **Left page:** full-bleed illustration
- **Right page:** all on-surface text from the node — title, narrative body, any question-and-answer pairs (both question and answer visible), any other visible text
- Both pages framed with book chrome: page texture, subtle spine shadow down the center of the spread, corner vignetting, serif body typography
- iPad Mini landscape is ~1133×744 pts. Design to this; test scaling up.

**Hidden content does not get its own screen.** It lives inside annotations on the right page (see §6).

### Illustration adaptation note

The single existing fully-illustrated scene (the porch) was designed for a full-screen scene view. It will need to be re-framed to fit the left-page panel. This is mostly a viewport/crop adjustment, not a rebuild.

---

## 5. Navigation & Transitions

- **Page turn:** horizontal swipe
- **Implementation:** `UIPageViewController` with `.pageCurl` transition, wrapped in `UIViewControllerRepresentable` for SwiftUI. Real paper-curl geometry with page-content texture on the curling surface.
- **No white-flash transitions between pages.** The prior per-scene flash system is retired. The only remaining flash moment under consideration is the Lost-style flash into the rainy pier within the Engagement Wood beat, and even that is TBD inside the new annotation framing.
- **Polish on top of stock UIKit curl:** paper texture, margins, ribbon bookmark, aged coloring, spine shadow. The curl geometry itself is UIKit's; the page contents are ours.

---

## 6. Annotation System (The New Click Points)

Annotations are **visible** cues layered on the right-page text. Tapping them reveals hidden content. They fully replace the previous invisible-hotspot system and absorb the "What I Was Thinking" internal-monologue system.

### Annotation types

- **Post-its** — tap to peel back, revealing a short memory, photo, or note underneath
- **Strikethroughs** — tap to reveal the struck-through original text (the version almost written)
- **Underlines** — tap to reveal a short margin reflection on why that line mattered
- **Dots / asterisks** — footnote-style, tap to expand a longer memory
- **Margin notes in Joshua's handwriting** — some always-visible; some tap-to-expand
- **Polaroids** — tucked into the page margin; tap to lift and view full photo

### Reveal behaviors

- Short text annotations: **inline expansion** (page reshapes to accommodate)
- Photos, polaroids, longer memories: **modal overlay** over the spread; tap anywhere to dismiss

### Voice of annotations

Margin notes and post-its are in **Joshua's voice** — the "god voice in the comments." This is where the rawness, the humor, the corrections, the specificity live. The cigarettes-as-excuse-to-linger, the wrong-hand proposal, the texting-from-the-same-room, the .4 kid — these beats primarily live in annotation content, with the main right-page narrative serving as scaffolding for them to push against.

---

## 7. Main Narrative Voice — OPEN QUESTION

The right-page main narrative needs a voice. Three candidates:

1. **Elise first-person** — her perspective looking back. Warm but strange to gift ("here's what I imagine you remember").
2. **Storybook third-person** — "In the summer of 2006, there was a boy on a porch…" Fable-like; gives annotations room to be intimate by contrast.
3. **"Official version"** — the sanitized public-story voice, deliberately tidy, that Joshua's margin notes push against. Highest-risk / highest-reward.

**Leaning:** Option 2 as default, with Option 3 on high-contrast pages (proposal, .4 kid). Not locked.

This decision blocks *narrative writing* but does not block *layout scaffolding.* Claude Code can proceed on §11 build steps 1–4 with placeholder text on the right page.

---

## 8. Story Structure

- **16 nodes (0–15)**, linear order preserved from existing `StoryModel.swift`: Porch, House, Kitchen, Hallway, Shiki, Conversation, Neighbor, Gazebo, Walk Back, First House, Princess, Hard Chapter, Kids, Saint Paul, Inverness, Ending
- **Narrator tag progression:** THE BOY → HER BOY → HER MAN — preserved, still structures the arc
- **Default mapping:** one node = one spread
- **Exception:** scenes with internal beats may span a mini-spread run. The gazebo / Engagement Wood beat (nodes 7–8) is the clearest case — establishing spread, then the flash/pier beat, then the wood memento reveal — potentially 2–3 spreads.
- **All 16 nodes' story content (titles, narratives, Q&A, hidden-layer content) must be preserved from `StoryModel.swift` and `DiscoveryState.swift`.** Do not rewrite story content as part of the architecture migration. A voice pass (§11 step 8) happens later, after Option 2/3 is locked.

---

## 9. Hidden Content Migration & the 2108 Ending

All pre-existing hidden-layer content survives. It migrates **into** the annotation system on the right page of the relevant spread:

- Hidden polaroids → tucked-into-margin photo annotations
- "What I Was Thinking" internal monologue → margin notes and post-its in Joshua's handwriting
- Glowing hidden words → underlined words on the page (optional: subtle pulse while unread)
- Engagement Wood beat (Lost-flash → rainy pier → tappable wood memento "Engagement Wood — 5/11/08") → preserved as internal interactivity, likely across a 2-spread run

### 2108 secret ending — leaning, not locked

- Hidden final spread, unlocked only after every prior spread has been viewed
- Possibly triggered by a specific gesture on the inside back cover after completion
- Final mechanic TBD

---

## 10. Visual Design System

### Book chrome

- Warm, aged-paper palette — not stark white
- Paper texture overlay (restrained; evocative, not cartoonish)
- Spine shadow down the vertical center of the spread
- Subtle corner vignetting
- Ribbon bookmark that appears when the book is complete (mechanic TBD; may double as 2108 entry point)

### Typography

- **Serif body** for right-page narrative — evokes printed book
- **Handwritten font** for margin notes, post-its, strikethroughs — must read unambiguously as "Joshua's handwriting," distinct from the printed body
- Type sizing calibrated for iPad Mini readability at natural hold distance

### Illustrations

- **Art media:** original work only — no third-party art, no copyright exposure. Both imported AI-generated PNGs (existing, covering nodes 0–9) and SwiftUI Canvas–drawn scenes are acceptable. No medium lock-in.
- Full-bleed on left page with subtle page-edge treatment so they feel printed rather than digital
- Existing illustrations may be resized/reframed to fit the left panel; no rebuilds required
- **Compiler hygiene (Canvas-drawn scenes only):** break complex Canvas expressions into separate drawing functions to avoid Swift compiler blowups — same rule as prior build

---

## 11. Build Order

1. **`SpreadView` scaffold** — static two-page layout, book chrome (paper texture, spine shadow, margins, corner vignette). No content yet.
2. **Page curl navigation** — `UIPageViewController` + `.pageCurl` wrapped for SwiftUI, hosting a list of `SpreadView`s. Swipe forward/back works on empty spreads.
3. **Node 0 content integration** — wire existing `StoryModel.swift` node 0 text into the right page; port the existing porch illustration to the left page (re-framed).
4. **Annotation primitives** — build each annotation type as a reusable SwiftUI component: post-it, strikethrough, underline, dot, margin-note, polaroid. Include tap-to-reveal (inline expansion + modal overlay).
5. **Content migration across all 16 nodes** — text to right pages, illustrations to left pages, hidden-layer content to annotations.
6. **`DiscoveryState` integration** — track annotation reveals, spread-read state, completion flag.
7. **2108 hidden final spread** — completion-gated unlock; mechanic per §9.
8. **Voice pass** — once Option 2/3/hybrid is locked, rewrite right-page narrative text across all 16 spreads.
9. **Table of contents** (if included; see §12).

---

## 12. Table of Contents — OPEN QUESTION

Candidate feature: a TOC page that fills in chapter titles as spreads are read, doubling as jump-to-any-read-spread navigation on a second pass. Leaning: include, populate progressively. Not locked.

---

## 13. Technical Architecture

- **App shell:** SwiftUI `App` with a single root view hosting the page-curl navigator
- **Page-curl wrapper:** `UIViewControllerRepresentable` around `UIPageViewController(transitionStyle: .pageCurl)`
- **Spread composition:** `SpreadView { LeftPageView(illustration:) ; RightPageView(node:) }`
- **`StoryModel.swift`** — plain-English story content for all 16 nodes; preserved
- **`DiscoveryState.swift`** — reveal tracking, spread-read state, completion state; preserved and extended
- **Annotation model:** struct with `type`, anchor (word/line/region on right page), and hidden-content payload
- **Modal overlay system:** single shared overlay controller for photo/long-memory reveals, dismissed on tap

---

## 14. Principles Carried Forward

- Specificity over generic sentiment. Real details land; pretty phrasing doesn't.
- .4 kid motif (two kids + all-black dog) — recurring visual reinforcement welcome
- White picket fence callback to the early kitchen conversation — preserve
- Cigarettes-as-excuse-to-linger, wrong-hand proposal, texting-from-same-room, Engagement Wood 5/11/08 — preserve, now as annotations
- Narrator tag progression (THE BOY → HER BOY → HER MAN) — preserve
- Story content stays in plain English in `StoryModel.swift` / `DiscoveryState.swift` — no logic entanglement
- Git commits with meaningful messages — continue

---

## 15. Open Questions (consolidated)

1. **Narrator voice** for right-page main text — Option 1 / 2 / 3 / hybrid (§7)
2. **2108 unlock mechanic** — final gesture / trigger (§9)
3. **Table of contents** — include? styling? (§12)
4. **Engagement Wood flash** — does the Lost-style white flash survive inside the annotation model, and if so, how? (§5, §9)
5. **Ribbon bookmark mechanic** — decorative on completion, or functional entry point to 2108? (§10)

---

*End of brief.*
