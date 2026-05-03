import SwiftUI

// MARK: - Hard Chapter Scene (Node 11)
// Uses the uploaded illustration from Assets: "HardChapterScene"
struct HardChapterSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("HardChapterScene")
            .resizable()
            .scaledToFit()
    }
}
