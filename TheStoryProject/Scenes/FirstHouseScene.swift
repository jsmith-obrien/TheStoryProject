import SwiftUI

// MARK: - First House Scene (Node 8)
// Uses the uploaded illustration from Assets: "FirstHouseScene"
struct FirstHouseSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("FirstHouseScene")
            .resizable()
            .scaledToFit()
    }
}
