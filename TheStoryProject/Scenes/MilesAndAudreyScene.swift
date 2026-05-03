import SwiftUI

// MARK: - Miles and Audrey Scene (Node 12)
// Uses the uploaded illustration from Assets: "MilesAndAudreyScene"
struct MilesAndAudreySceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("MilesAndAudreyScene")
            .resizable()
            .scaledToFit()
    }
}
