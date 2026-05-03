import SwiftUI

// MARK: - Saint Paul Scene (Node 13)
// Uses the uploaded illustration from Assets: "SaintPaulScene"
struct SaintPaulSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("SaintPaulScene")
            .resizable()
            .scaledToFit()
    }
}
