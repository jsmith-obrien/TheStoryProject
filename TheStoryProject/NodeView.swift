import SwiftUI

// MARK: - Node View
struct NodeView: View {
    let node: StoryNode
    let onContinue: () -> Void
    @EnvironmentObject var discovery: DiscoveryState
    @State private var selectedChoice: Int? = nil
    @State private var showResponse: Bool = false
    @State private var appeared: Bool = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: node.theme.backgroundColors,
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [node.theme.glowColor.opacity(0.15), Color.clear],
                center: .init(x: 0.7, y: 0.2),
                startRadius: 0,
                endRadius: 400
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                SceneIllustration(node: node, selectedChoice: selectedChoice)
                    .frame(maxWidth: .infinity)
                    .frame(height: 300)
                    .opacity(appeared ? 1 : 0)

                StoryContentView(
                    node: node,
                    selectedChoice: $selectedChoice,
                    showResponse: $showResponse,
                    appeared: appeared,
                    onContinue: onContinue
                )
                .environmentObject(discovery)
            }

            // DEV: progress marker — remove before shipping
            if [4, 7, 8, 13].contains(node.id) {
                VStack {
                    HStack {
                        Spacer()
                        Text("DONE")
                            .font(.system(size: 48, weight: .black, design: .rounded))
                            .foregroundColor(.red)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.85))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.red, lineWidth: 4)
                            )
                            .rotationEffect(.degrees(-12))
                            .padding(.top, 24)
                            .padding(.trailing, 24)
                    }
                    Spacer()
                }
                .allowsHitTesting(false)
            }
        }
        .onAppear {
            selectedChoice = nil
            showResponse = false
            withAnimation(.easeIn(duration: 1.2)) { appeared = true }
        }
    }
}

// MARK: - Story Content
struct StoryContentView: View {
    let node: StoryNode
    @Binding var selectedChoice: Int?
    @Binding var showResponse: Bool
    let appeared: Bool
    let onContinue: () -> Void
    @EnvironmentObject var discovery: DiscoveryState

    var isLastNode: Bool { node.id == Story.nodes.count - 1 }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                HStack(alignment: .firstTextBaseline, spacing: 12) {
                    Text(node.narratorTag)
                        .font(.system(size: 10, weight: .regular, design: .serif))
                        .tracking(4)
                        .foregroundColor(node.theme.accentColor.opacity(0.6))
                    Text("·")
                        .foregroundColor(node.theme.accentColor.opacity(0.3))
                    Text(node.title)
                        .font(.system(size: 22, weight: .semibold, design: .serif))
                        .foregroundColor(node.theme.textColor)
                }
                .padding(.bottom, 16)
                .opacity(appeared ? 1 : 0)

                Text(node.prose)
                    .font(.system(size: 15, weight: .light, design: .serif))
                    .foregroundColor(node.theme.subtleTextColor)
                    .lineSpacing(7)
                    .padding(.bottom, 32)
                    .opacity(appeared ? 1 : 0)

                if selectedChoice == nil {
                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(0..<node.choices.count, id: \.self) { index in
                            ThoughtLine(
                                text: node.choices[index].text,
                                accentColor: node.theme.accentColor,
                                textColor: node.theme.subtleTextColor,
                                highlightColor: node.theme.textColor
                            ) {
                                withAnimation(.easeInOut(duration: 0.5)) {
                                    selectedChoice = index
                                    showResponse = true
                                }
                            }
                        }
                    }
                    .opacity(appeared ? 1 : 0)
                    .transition(.opacity)
                }

                if showResponse, let choice = selectedChoice {
                    VStack(alignment: .leading, spacing: 24) {
                        Text(node.choices[choice].response)
                            .font(.system(size: 15, weight: .light, design: .serif))
                            .italic()
                            .foregroundColor(node.theme.textColor.opacity(0.92))
                            .lineSpacing(7)

                        Button(action: {
                            if !isLastNode { onContinue() }
                        }) {
                            HStack(spacing: 8) {
                                Text(isLastNode ? "The End." : "Continue")
                                    .font(.system(size: 11, weight: .regular, design: .serif))
                                    .tracking(3)
                                    .textCase(.uppercase)
                                    .foregroundColor(node.theme.accentColor.opacity(0.8))
                                if !isLastNode {
                                    Image(systemName: "arrow.right")
                                        .font(.system(size: 10))
                                        .foregroundColor(node.theme.accentColor.opacity(0.6))
                                }
                            }
                        }
                        .buttonStyle(.plain)

                        // Hidden 2108 trigger — only on final node
                        if isLastNode {
                            Text("fifty")
                                .font(.system(size: 11, weight: .light, design: .serif))
                                .foregroundColor(node.theme.accentColor.opacity(0.08))
                                .padding(.top, 16)
                                .onTapGesture {
                                    discovery.trigger2108()
                                }
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                    .padding(.top, 8)
                }

                Spacer().frame(height: 60)
            }
            .padding(.horizontal, 48)
            .padding(.top, 28)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
    }
}

// MARK: - Thought Line
struct ThoughtLine: View {
    let text: String
    let accentColor: Color
    let textColor: Color
    let highlightColor: Color
    let action: () -> Void
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Circle()
                    .fill(accentColor.opacity(hovered ? 0.8 : 0.35))
                    .frame(width: 5, height: 5)
                Text(text)
                    .font(.system(size: 14, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(hovered ? highlightColor : textColor.opacity(0.75))
            }
        }
        .buttonStyle(.plain)
        .onHover { over in
            withAnimation(.easeInOut(duration: 0.2)) { hovered = over }
        }
    }
}
