import SwiftUI

// MARK: - Conversation Scene (Node 4)
// Uses the uploaded illustration from Assets: "ConversationScene"
struct ConversationSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Image("ConversationScene")
            .resizable()
            .scaledToFit()
    }
}
