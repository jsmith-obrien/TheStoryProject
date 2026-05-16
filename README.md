# The Story of Us

An interactive illustrated storybook for iPad — a two-page-spread reading experience with full-bleed illustrations and a layered annotation system for hidden, tap-to-reveal content.

## About

A complete iPad app taken from concept to a polished build running on physical hardware. I authored the narrative, designed the application architecture and interaction model, wrote the development specification that drove the build, and directed an AI coding agent (Claude Code) to implement it in SwiftUI.

The project went through two full architectural pivots before landing on its final form — each retired because it didn't serve the story's emotional arc. The decision to simplify was the work.

**My role:** product design · architecture & technical direction · specification authoring · QA

> Story content is sanitized in this repository; it was originally written for a specific reader.

## Architecture

- **Format** — A two-page-spread book: full-bleed illustration on the left page, narrative text and annotations on the right.
- **Navigation** — UIKit `.pageCurl` page-transition wrapped in SwiftUI; a linear progression through 13 nodes.
- **Annotation system** — The emotional core. Hidden content is surfaced as *visible-but-layered* elements — post-its, handwritten margin notes, polaroids, strikethroughs — each with its own tap-to-reveal behavior, rather than invisible hotspots discovered by chance.
- **Illustrations** — Rendered programmatically with SwiftUI's Canvas API.
- **Completion gating** — A hidden final spread unlocks only after all 13 nodes have been viewed, making the ending an earned reward rather than a casual discovery.

Story content and presentation logic are kept architecturally separate, so narrative edits never require touching application code.

## Tech Stack

Swift · SwiftUI · UIKit · Xcode · Git

## Process

Built over roughly five months of evenings on an approximately $200 tooling budget (Apple Developer Program membership and AI API credits).

A single source-of-truth specification document (`PROJECT_BRIEF.md`) drove autonomous, incremental build steps. Development proceeded in discrete, testable increments, each verified on physical hardware before moving on.

**Target device:** iPad Mini, landscape orientation locked, layout scaling to larger iPads.

## Key Decisions

- **Linear over non-linear.** Two earlier structures — a hub-and-spoke navigation model and a per-scene thematic system — were each built and then retired. A linear book format won because architectural simplicity served the emotional arc better than novelty did.
- **Visible, not invisible.** Hidden content works best when it is layered and discoverable through interaction, not concealed and found by accident.
- **Earned effects.** Special transitions are reserved for specific high-stakes moments; spending them everywhere would spend their impact.
