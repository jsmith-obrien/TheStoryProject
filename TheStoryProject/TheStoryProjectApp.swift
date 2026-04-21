//
//  TheStoryProjectApp.swift
//  TheStoryProject
//
//  Created by Joshua Smith-OBrien on 2/25/26.
//

import SwiftUI

@main
struct TheStoryProjectApp: App {
    var body: some Scene {
        WindowGroup {
            #if canImport(UIKit)
            // Primary target: iPadOS book with page-curl navigation.
            // Full immersion: no status bar, no home indicator, no
            // multitasking overlay bar.
            BookView()
                .ignoresSafeArea()
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
            #else
            // macOS target is retired per PROJECT_BRIEF §2. Kept as a
            // fallback so the multiplatform build still produces a
            // usable binary until macOS is dropped from the target list.
            ContentView()
            #endif
        }
    }
}
