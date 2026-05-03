import SwiftUI

// MARK: - House Scene (Node 1)
// Uses the uploaded illustration from Assets: "HouseScene"
struct HouseSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("HouseScene")
            .resizable()
            .scaledToFit()
    }
}
