import SwiftUI

// MARK: - Princess Scene (Node 10)
// Uses the uploaded illustration from Assets: "PrincessScene"
struct PrincessSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("PrincessScene")
            .resizable()
            .scaledToFit()
    }
}
