import SwiftUI

struct ContentView: View {
    var body: some View {
        NodeView()
    }
}

// MARK: - Node View
struct NodeView: View {
    @State private var selectedChoice: Int? = nil
    @State private var appeared: Bool = false
    @State private var showResponse: Bool = false

    let choices = [
        "The way she talked.",
        "You didn't want the cigarette to end."
    ]

    let responses = [
        "Like she wasn't performing for anyone. Like she'd already decided you were safe. You weren't used to that.",
        "Just a porch. Just a night. Just two people standing closer than strangers needed to. You knew you'd remember it."
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.08, green: 0.04, blue: 0.01),
                    Color(red: 0.14, green: 0.08, blue: 0.02),
                    Color(red: 0.06, green: 0.03, blue: 0.01)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                PorchSceneView(selectedChoice: selectedChoice)
                    .frame(maxWidth: .infinity)
                    .frame(height: 340)
                    .opacity(appeared ? 1 : 0)

                StoryContentView(
                    selectedChoice: $selectedChoice,
                    showResponse: $showResponse,
                    appeared: appeared,
                    choices: choices,
                    responses: responses
                )
            }
        }
        .frame(minWidth: 800, minHeight: 640)
        .onAppear {
            withAnimation(.easeIn(duration: 1.4)) {
                appeared = true
            }
        }
    }
}

// MARK: - Story Content
struct StoryContentView: View {
    @Binding var selectedChoice: Int?
    @Binding var showResponse: Bool
    let appeared: Bool
    let choices: [String]
    let responses: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text("THE BOY")
                    .font(.system(size: 10, weight: .regular, design: .serif))
                    .tracking(4)
                    .foregroundColor(Color(red: 0.76, green: 0.56, blue: 0.30).opacity(0.6))
                Text("·")
                    .foregroundColor(Color(red: 0.76, green: 0.56, blue: 0.30).opacity(0.3))
                Text("The Porch")
                    .font(.system(size: 22, weight: .semibold, design: .serif))
                    .foregroundColor(Color(red: 1.0, green: 0.93, blue: 0.82))
            }
            .padding(.bottom, 16)
            .opacity(appeared ? 1 : 0)

            Text("Night. A cigarette. Two people on a beat-up porch, talking longer than they meant to.")
                .font(.system(size: 15, weight: .light, design: .serif))
                .foregroundColor(Color(red: 0.85, green: 0.74, blue: 0.58))
                .lineSpacing(7)
                .padding(.bottom, 8)
                .opacity(appeared ? 1 : 0)

            Text("What do you remember most?")
                .font(.system(size: 14, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Color(red: 0.85, green: 0.74, blue: 0.58).opacity(0.7))
                .padding(.bottom, 24)
                .opacity(appeared ? 1 : 0)

            if selectedChoice == nil {
                VStack(alignment: .leading, spacing: 14) {
                    ForEach(0..<choices.count, id: \.self) { index in
                        ThoughtLine(text: choices[index]) {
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
                VStack(alignment: .leading, spacing: 20) {
                    Text(responses[choice])
                        .font(.system(size: 15, weight: .light, design: .serif))
                        .italic()
                        .foregroundColor(Color(red: 1.0, green: 0.93, blue: 0.82).opacity(0.92))
                        .lineSpacing(7)

                    Button(action: {}) {
                        HStack(spacing: 8) {
                            Text("Continue")
                                .font(.system(size: 11, weight: .regular, design: .serif))
                                .tracking(3)
                                .textCase(.uppercase)
                                .foregroundColor(Color(red: 0.76, green: 0.56, blue: 0.30).opacity(0.8))
                            Image(systemName: "arrow.right")
                                .font(.system(size: 10))
                                .foregroundColor(Color(red: 0.76, green: 0.56, blue: 0.30).opacity(0.6))
                        }
                    }
                    .buttonStyle(.plain)
                }
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .padding(.horizontal, 48)
        .padding(.vertical, 32)
        .frame(maxWidth: 600)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Thought Line
struct ThoughtLine: View {
    let text: String
    let action: () -> Void
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Circle()
                    .fill(Color(red: 1.0, green: 0.65, blue: 0.2).opacity(hovered ? 0.8 : 0.35))
                    .frame(width: 5, height: 5)
                Text(text)
                    .font(.system(size: 14, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(
                        hovered
                        ? Color(red: 1.0, green: 0.93, blue: 0.82)
                        : Color(red: 0.85, green: 0.74, blue: 0.58).opacity(0.75)
                    )
            }
        }
        .buttonStyle(.plain)
        .onHover { over in
            withAnimation(.easeInOut(duration: 0.2)) {
                hovered = over
            }
        }
    }
}

// MARK: - Porch Scene
struct PorchSceneView: View {
    let selectedChoice: Int?

    var lightIntensity: Double {
        switch selectedChoice {
        case 0: return 0.55
        case 1: return 0.30
        default: return 0.40
        }
    }

    var figureProximity: Double {
        switch selectedChoice {
        case 0: return 0.0
        case 1: return 14.0
        default: return 7.0
        }
    }

    var smokeOpacity: Double {
        selectedChoice == 1 ? 0.55 : 0.25
    }

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawLight(context: context, size: size)
            drawStructure(context: context, size: size)
            drawFigures(context: context, size: size)
            drawSmoke(context: context, size: size)
            drawTrees(context: context, size: size)
        }
        .animation(.easeInOut(duration: 0.8), value: selectedChoice)
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height

        var skyPath = Path()
        skyPath.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(skyPath, with: .color(Color(red: 0.04, green: 0.02, blue: 0.06)))

        let stars: [(Double, Double, Double)] = [
            (0.08,0.08,1.2),(0.15,0.04,0.9),(0.22,0.12,1.0),
            (0.35,0.06,1.4),(0.42,0.15,0.8),(0.55,0.04,1.1),
            (0.63,0.09,0.9),(0.72,0.05,1.3),(0.80,0.11,1.0),
            (0.88,0.07,0.8),(0.93,0.14,1.2),(0.12,0.20,0.7),
            (0.48,0.18,0.9),(0.76,0.19,1.1),(0.30,0.16,0.8)
        ]
        for (sx, sy, sr) in stars {
            var p = Path()
            p.addEllipse(in: CGRect(x: w*sx - sr/2, y: h*sy - sr/2, width: sr, height: sr))
            context.fill(p, with: .color(.white.opacity(0.6)))
        }
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let lc = CGPoint(x: w * 0.5, y: h * 0.18)

        var ctx = context
        ctx.opacity = lightIntensity

        var glow = Path()
        glow.addEllipse(in: CGRect(x: lc.x - 180, y: lc.y - 40, width: 360, height: 220))
        ctx.fill(glow, with: .color(Color(red: 1.0, green: 0.72, blue: 0.3).opacity(0.25)))

        var inner = Path()
        inner.addEllipse(in: CGRect(x: lc.x - 80, y: lc.y - 20, width: 160, height: 100))
        ctx.fill(inner, with: .color(Color(red: 1.0, green: 0.85, blue: 0.55).opacity(0.35)))

        var bulb = Path()
        bulb.addEllipse(in: CGRect(x: lc.x - 5, y: lc.y - 5, width: 10, height: 10))
        context.fill(bulb, with: .color(Color(red: 1.0, green: 0.95, blue: 0.7)))
    }

    func drawStructure(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height

        var floor = Path()
        floor.addRect(CGRect(x: 0, y: h*0.82, width: w, height: h*0.18))
        context.fill(floor, with: .color(Color(red: 0.14, green: 0.09, blue: 0.04)))

        for i in 0..<6 {
            var board = Path()
            board.move(to: CGPoint(x: 0, y: h*0.82 + Double(i)*5))
            board.addLine(to: CGPoint(x: w, y: h*0.82 + Double(i)*5))
            context.stroke(board, with: .color(Color(red: 0.20, green: 0.13, blue: 0.06).opacity(0.6)), lineWidth: 1)
        }

        var wall = Path()
        wall.addRect(CGRect(x: w*0.15, y: h*0.22, width: w*0.70, height: h*0.60))
        context.fill(wall, with: .color(Color(red: 0.18, green: 0.13, blue: 0.08)))

        for i in 0..<8 {
            var siding = Path()
            siding.move(to: CGPoint(x: w*0.15, y: h*0.22 + Double(i)*(h*0.60/8)))
            siding.addLine(to: CGPoint(x: w*0.85, y: h*0.22 + Double(i)*(h*0.60/8)))
            context.stroke(siding, with: .color(Color(red: 0.24, green: 0.17, blue: 0.10).opacity(0.5)), lineWidth: 1)
        }

        var window = Path()
        window.addRoundedRect(in: CGRect(x: w*0.20, y: h*0.30, width: w*0.22, height: h*0.25), cornerSize: CGSize(width: 2, height: 2))
        context.fill(window, with: .color(Color(red: 0.85, green: 0.65, blue: 0.30).opacity(0.35)))

        var door = Path()
        door.addRoundedRect(in: CGRect(x: w*0.56, y: h*0.40, width: w*0.16, height: h*0.42), cornerSize: CGSize(width: 3, height: 3))
        context.fill(door, with: .color(Color(red: 0.28, green: 0.15, blue: 0.06)))

        var knob = Path()
        knob.addEllipse(in: CGRect(x: w*0.565, y: h*0.607, width: 6, height: 6))
        context.fill(knob, with: .color(Color(red: 0.80, green: 0.65, blue: 0.30)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let himX = w * 0.42 - figureProximity
        let herX = w * 0.54 + figureProximity

        // Him
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX-8, y: h*0.82))
        himLegs.addLine(to: CGPoint(x: himX-4, y: h*0.66))
        himLegs.addLine(to: CGPoint(x: himX+4, y: h*0.66))
        himLegs.addLine(to: CGPoint(x: himX+8, y: h*0.82))
        context.fill(himLegs, with: .color(Color(red: 0.22, green: 0.16, blue: 0.10)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX-10, y: h*0.66))
        himTorso.addLine(to: CGPoint(x: himX-8, y: h*0.46))
        himTorso.addLine(to: CGPoint(x: himX+8, y: h*0.46))
        himTorso.addLine(to: CGPoint(x: himX+10, y: h*0.66))
        context.fill(himTorso, with: .color(Color(red: 0.28, green: 0.20, blue: 0.12)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX-9, y: h*0.37, width: 18, height: 20))
        context.fill(himHead, with: .color(Color(red: 0.72, green: 0.55, blue: 0.40)))

        var himArm = Path()
        himArm.move(to: CGPoint(x: himX+6, y: h*0.52))
        himArm.addQuadCurve(to: CGPoint(x: himX+18, y: h*0.44), control: CGPoint(x: himX+14, y: h*0.50))
        context.stroke(himArm, with: .color(Color(red: 0.55, green: 0.40, blue: 0.28)), lineWidth: 3)

        var cig = Path()
        cig.move(to: CGPoint(x: himX+18, y: h*0.44))
        cig.addLine(to: CGPoint(x: himX+26, y: h*0.42))
        context.stroke(cig, with: .color(.white.opacity(0.8)), lineWidth: 2)

        // Her
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX-7, y: h*0.82))
        herLegs.addLine(to: CGPoint(x: herX-3, y: h*0.66))
        herLegs.addLine(to: CGPoint(x: herX+3, y: h*0.66))
        herLegs.addLine(to: CGPoint(x: herX+7, y: h*0.82))
        context.fill(herLegs, with: .color(Color(red: 0.30, green: 0.18, blue: 0.10)))

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX-9, y: h*0.66))
        herTorso.addLine(to: CGPoint(x: herX-7, y: h*0.48))
        herTorso.addLine(to: CGPoint(x: herX+7, y: h*0.48))
        herTorso.addLine(to: CGPoint(x: herX+9, y: h*0.66))
        context.fill(herTorso, with: .color(Color(red: 0.45, green: 0.25, blue: 0.15)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX-8, y: h*0.39, width: 16, height: 18))
        context.fill(herHead, with: .color(Color(red: 0.80, green: 0.62, blue: 0.45)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX-8, y: h*0.44))
        hair.addQuadCurve(to: CGPoint(x: herX+8, y: h*0.44), control: CGPoint(x: herX, y: h*0.36))
        hair.addLine(to: CGPoint(x: herX+10, y: h*0.50))
        hair.addLine(to: CGPoint(x: herX-10, y: h*0.50))
        context.fill(hair, with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))

        var herArm = Path()
        herArm.move(to: CGPoint(x: herX-6, y: h*0.54))
        herArm.addQuadCurve(to: CGPoint(x: herX-12, y: h*0.64), control: CGPoint(x: herX-14, y: h*0.58))
        context.stroke(herArm, with: .color(Color(red: 0.65, green: 0.48, blue: 0.33)), lineWidth: 3)
    }

    func drawSmoke(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height
        let himX = w * 0.42 - figureProximity

        var ctx = context
        ctx.opacity = smokeOpacity
        for i in 0..<4 {
            var p = Path()
            let sx = himX + 26 + Double(i)*3
            let sy = h*0.42 - Double(i)*18
            p.addEllipse(in: CGRect(x: sx-4-Double(i)*2, y: sy-4, width: 8+Double(i)*4, height: 8+Double(i)*3))
            ctx.fill(p, with: .color(Color.white.opacity(0.12 - Double(i)*0.02)))
        }
    }

    func drawTrees(context: GraphicsContext, size: CGSize) {
        let w = size.width
        let h = size.height

        var t1 = Path()
        t1.move(to: CGPoint(x: w*0.05, y: h*0.22))
        t1.addQuadCurve(to: CGPoint(x: w*0.14, y: h*0.22), control: CGPoint(x: w*0.095, y: h*0.04))
        t1.addLine(to: CGPoint(x: w*0.10, y: h*0.60))
        t1.addLine(to: CGPoint(x: w*0.08, y: h*0.60))
        context.fill(t1, with: .color(Color(red: 0.06, green: 0.08, blue: 0.04)))

        var t2 = Path()
        t2.move(to: CGPoint(x: w*0.84, y: h*0.18))
        t2.addQuadCurve(to: CGPoint(x: w*0.96, y: h*0.20), control: CGPoint(x: w*0.92, y: h*0.02))
        t2.addLine(to: CGPoint(x: w*0.93, y: h*0.60))
        t2.addLine(to: CGPoint(x: w*0.90, y: h*0.60))
        context.fill(t2, with: .color(Color(red: 0.05, green: 0.07, blue: 0.03)))
    }
}

#Preview {
    ContentView()
        .frame(width: 900, height: 640)
}
