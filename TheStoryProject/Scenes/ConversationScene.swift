import SwiftUI

// MARK: - Conversation Scene (Node 2)
// Warm amber — the pretending ends, quiet reckoning, two people sitting close
struct ConversationSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawRoom(context: context, size: size)
            drawCouch(context: context, size: size)
            drawFigures(context: context, size: size)
            drawLampLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.08, green: 0.05, blue: 0.02)))
    }

    func drawRoom(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Wall
        var wall = Path()
        wall.addRect(CGRect(x: w * 0.10, y: h * 0.05, width: w * 0.80, height: h * 0.70))
        context.fill(wall, with: .color(Color(red: 0.12, green: 0.08, blue: 0.04)))

        // Floor
        var floor = Path()
        floor.addRect(CGRect(x: 0, y: h * 0.75, width: w, height: h * 0.25))
        context.fill(floor, with: .color(Color(red: 0.10, green: 0.06, blue: 0.03)))

        // Window — night outside
        var window = Path()
        window.addRoundedRect(in: CGRect(x: w * 0.65, y: h * 0.12, width: w * 0.18, height: h * 0.28),
                               cornerSize: CGSize(width: 2, height: 2))
        context.fill(window, with: .color(Color(red: 0.04, green: 0.03, blue: 0.06)))
        // Window frame
        context.stroke(window, with: .color(Color(red: 0.18, green: 0.13, blue: 0.08)), lineWidth: 2)
        // Window divider
        var wDiv = Path()
        wDiv.move(to: CGPoint(x: w * 0.74, y: h * 0.12))
        wDiv.addLine(to: CGPoint(x: w * 0.74, y: h * 0.40))
        context.stroke(wDiv, with: .color(Color(red: 0.18, green: 0.13, blue: 0.08)), lineWidth: 1.5)

        // Stars in window
        let stars: [(Double, Double, Double)] = [
            (0.68, 0.16, 0.8), (0.72, 0.22, 1.0), (0.78, 0.18, 0.7),
            (0.80, 0.30, 0.9), (0.70, 0.35, 0.6)
        ]
        for (sx, sy, sr) in stars {
            var s = Path()
            s.addEllipse(in: CGRect(x: w * sx, y: h * sy, width: sr, height: sr))
            context.fill(s, with: .color(.white.opacity(0.5)))
        }
    }

    func drawCouch(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Couch back
        var back = Path()
        back.addRoundedRect(in: CGRect(x: w * 0.22, y: h * 0.50, width: w * 0.42, height: h * 0.12),
                            cornerSize: CGSize(width: 6, height: 6))
        context.fill(back, with: .color(Color(red: 0.22, green: 0.14, blue: 0.07)))

        // Couch seat
        var seat = Path()
        seat.addRoundedRect(in: CGRect(x: w * 0.20, y: h * 0.60, width: w * 0.46, height: h * 0.10),
                            cornerSize: CGSize(width: 4, height: 4))
        context.fill(seat, with: .color(Color(red: 0.26, green: 0.17, blue: 0.09)))

        // Couch arm left
        var armL = Path()
        armL.addRoundedRect(in: CGRect(x: w * 0.18, y: h * 0.48, width: w * 0.05, height: h * 0.24),
                            cornerSize: CGSize(width: 3, height: 3))
        context.fill(armL, with: .color(Color(red: 0.24, green: 0.16, blue: 0.08)))

        // Couch arm right
        var armR = Path()
        armR.addRoundedRect(in: CGRect(x: w * 0.63, y: h * 0.48, width: w * 0.05, height: h * 0.24),
                            cornerSize: CGSize(width: 3, height: 3))
        context.fill(armR, with: .color(Color(red: 0.24, green: 0.16, blue: 0.08)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Him — sitting on couch, leaning slightly forward
        let himX = w * 0.34

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 10, y: h * 0.62))
        himTorso.addLine(to: CGPoint(x: himX - 8, y: h * 0.42))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.42))
        himTorso.addLine(to: CGPoint(x: himX + 10, y: h * 0.62))
        context.fill(himTorso, with: .color(Color(red: 0.26, green: 0.18, blue: 0.10)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 9, y: h * 0.33, width: 18, height: 20))
        context.fill(himHead, with: .color(Color(red: 0.72, green: 0.55, blue: 0.40)))

        // His legs
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 8, y: h * 0.62))
        himLegs.addLine(to: CGPoint(x: himX - 12, y: h * 0.78))
        context.stroke(himLegs, with: .color(Color(red: 0.20, green: 0.14, blue: 0.08)), lineWidth: 5)
        var himLeg2 = Path()
        himLeg2.move(to: CGPoint(x: himX + 6, y: h * 0.62))
        himLeg2.addLine(to: CGPoint(x: himX + 2, y: h * 0.78))
        context.stroke(himLeg2, with: .color(Color(red: 0.20, green: 0.14, blue: 0.08)), lineWidth: 5)

        // Arm — resting on knee
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX + 8, y: h * 0.48))
        himArm.addQuadCurve(to: CGPoint(x: himX + 4, y: h * 0.62),
                            control: CGPoint(x: himX + 14, y: h * 0.56))
        context.stroke(himArm, with: .color(Color(red: 0.55, green: 0.40, blue: 0.28)), lineWidth: 3)

        // Her — sitting close, turned toward him
        let herX = w * 0.50

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 8, y: h * 0.62))
        herTorso.addLine(to: CGPoint(x: herX - 6, y: h * 0.44))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.44))
        herTorso.addLine(to: CGPoint(x: herX + 10, y: h * 0.62))
        context.fill(herTorso, with: .color(Color(red: 0.42, green: 0.24, blue: 0.14)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 8, y: h * 0.35, width: 16, height: 18))
        context.fill(herHead, with: .color(Color(red: 0.80, green: 0.62, blue: 0.45)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 8, y: h * 0.40))
        hair.addQuadCurve(to: CGPoint(x: herX + 8, y: h * 0.40),
                          control: CGPoint(x: herX, y: h * 0.32))
        hair.addLine(to: CGPoint(x: herX + 10, y: h * 0.46))
        hair.addLine(to: CGPoint(x: herX - 10, y: h * 0.46))
        context.fill(hair, with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))

        // Her legs tucked
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 4, y: h * 0.62))
        herLegs.addQuadCurve(to: CGPoint(x: herX - 14, y: h * 0.72),
                             control: CGPoint(x: herX - 12, y: h * 0.65))
        context.stroke(herLegs, with: .color(Color(red: 0.28, green: 0.16, blue: 0.08)), lineWidth: 5)

        // Her arm reaching toward him
        var herArm = Path()
        herArm.move(to: CGPoint(x: herX - 6, y: h * 0.50))
        herArm.addQuadCurve(to: CGPoint(x: himX + 6, y: h * 0.50),
                            control: CGPoint(x: (himX + herX) / 2, y: h * 0.46))
        context.stroke(herArm, with: .color(Color(red: 0.65, green: 0.48, blue: 0.33)), lineWidth: 2.5)
    }

    func drawLampLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Lamp on side table
        var lampBase = Path()
        lampBase.addRect(CGRect(x: w * 0.14, y: h * 0.48, width: 6, height: 20))
        context.fill(lampBase, with: .color(Color(red: 0.30, green: 0.22, blue: 0.14)))

        var lampShade = Path()
        lampShade.move(to: CGPoint(x: w * 0.12, y: h * 0.48))
        lampShade.addLine(to: CGPoint(x: w * 0.14, y: h * 0.38))
        lampShade.addLine(to: CGPoint(x: w * 0.20, y: h * 0.38))
        lampShade.addLine(to: CGPoint(x: w * 0.22, y: h * 0.48))
        context.fill(lampShade, with: .color(Color(red: 0.80, green: 0.60, blue: 0.30).opacity(0.5)))

        // Warm glow from lamp
        var glow = Path()
        glow.addEllipse(in: CGRect(x: w * 0.05, y: h * 0.25, width: w * 0.35, height: h * 0.45))
        context.fill(glow, with: .color(Color(red: 1.0, green: 0.72, blue: 0.30).opacity(0.08)))

        // Subtle glow on the two figures
        var figureGlow = Path()
        figureGlow.addEllipse(in: CGRect(x: w * 0.28, y: h * 0.30, width: w * 0.30, height: h * 0.40))
        context.fill(figureGlow, with: .color(Color(red: 1.0, green: 0.80, blue: 0.45).opacity(0.06)))
    }
}
