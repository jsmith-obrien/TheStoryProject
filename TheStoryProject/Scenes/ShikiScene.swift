import SwiftUI

// MARK: - Shiki Scene (Node 4)
// Uses the uploaded illustration from Assets: "ShikiScene"
// First date — Shiki, the hole-in-the-wall Japanese place. 2007.
struct ShikiSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("ShikiScene")
            .resizable()
            .scaledToFit()
    }
}
