import SwiftUI

// MARK: - Ending Scene (Node 12)
// Deep space — two figures walking forward into the unknown, not looking back
struct EndingSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSpace(context: context, size: size)
            drawTerrain(context: context, size: size)
            drawHorizon(context: context, size: size)
            drawFigures(context: context, size: size)
            drawStars(context: context, size: size)
        }
    }

    func drawSpace(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.01, green: 0.02, blue: 0.05)))
    }

    func drawTerrain(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Alien terrain — unfamiliar, forward-looking
        var ground = Path()
        ground.move(to: CGPoint(x: 0, y: h * 0.78))
        ground.addQuadCurve(to: CGPoint(x: w * 0.30, y: h * 0.76),
                            control: CGPoint(x: w * 0.15, y: h * 0.80))
        ground.addQuadCurve(to: CGPoint(x: w * 0.60, y: h * 0.78),
                            control: CGPoint(x: w * 0.45, y: h * 0.74))
        ground.addQuadCurve(to: CGPoint(x: w, y: h * 0.76),
                            control: CGPoint(x: w * 0.80, y: h * 0.80))
        ground.addLine(to: CGPoint(x: w, y: h))
        ground.addLine(to: CGPoint(x: 0, y: h))
        context.fill(ground, with: .color(Color(red: 0.06, green: 0.06, blue: 0.10)))

        // Subtle terrain texture
        for i in 0..<8 {
            var ridge = Path()
            let ry = h * 0.80 + Double(i) * h * 0.025
            ridge.move(to: CGPoint(x: Double(i) * w * 0.05, y: ry))
            ridge.addQuadCurve(to: CGPoint(x: Double(i) * w * 0.05 + w * 0.30, y: ry + 2),
                               control: CGPoint(x: Double(i) * w * 0.05 + w * 0.15, y: ry - 3))
            context.stroke(ridge, with: .color(Color(red: 0.12, green: 0.12, blue: 0.18).opacity(0.15)), lineWidth: 0.5)
        }

        // Footprints leading forward — two sets, diverging slightly then converging
        for i in stride(from: 0.0, through: 8.0, by: 1.0) {
            let dist = i / 8.0
            let y = h * 0.78 + (1 - dist) * h * 0.15
            let spreadL = (1 - dist) * 8
            let spreadR = (1 - dist) * 8
            let cx = w * 0.50
            let scale = 0.3 + dist * 0.7

            // Left footprint
            var fpL = Path()
            fpL.addEllipse(in: CGRect(x: cx - spreadL - 3 * scale, y: y,
                                       width: 3 * scale, height: 2 * scale))
            context.fill(fpL, with: .color(Color(red: 0.18, green: 0.16, blue: 0.25).opacity(0.12 * scale)))

            // Right footprint
            var fpR = Path()
            fpR.addEllipse(in: CGRect(x: cx + spreadR, y: y - 4 * scale,
                                       width: 3 * scale, height: 2 * scale))
            context.fill(fpR, with: .color(Color(red: 0.18, green: 0.16, blue: 0.25).opacity(0.12 * scale)))
        }
    }

    func drawHorizon(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Bright unknown ahead — something luminous on the horizon
        var horizonGlow = Path()
        horizonGlow.addEllipse(in: CGRect(x: w * 0.25, y: h * 0.58, width: w * 0.50, height: h * 0.25))
        context.fill(horizonGlow, with: .color(Color(red: 0.20, green: 0.18, blue: 0.40).opacity(0.12)))

        var innerGlow = Path()
        innerGlow.addEllipse(in: CGRect(x: w * 0.38, y: h * 0.65, width: w * 0.24, height: h * 0.12))
        context.fill(innerGlow, with: .color(Color(red: 0.30, green: 0.28, blue: 0.55).opacity(0.08)))

        // Horizon line — barely there
        var horizon = Path()
        horizon.move(to: CGPoint(x: 0, y: h * 0.76))
        horizon.addLine(to: CGPoint(x: w, y: h * 0.76))
        context.stroke(horizon, with: .color(Color(red: 0.25, green: 0.22, blue: 0.40).opacity(0.08)), lineWidth: 0.5)
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures — walking FORWARD, away from camera, into the horizon
        // Seen from behind — facing the unknown together
        let himX = w * 0.46
        let herX = w * 0.54

        // Him
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 6, y: h * 0.78))
        himLegs.addLine(to: CGPoint(x: himX - 3, y: h * 0.62))
        himLegs.addLine(to: CGPoint(x: himX + 4, y: h * 0.62))
        himLegs.addLine(to: CGPoint(x: himX + 7, y: h * 0.78))
        context.fill(himLegs, with: .color(Color(red: 0.14, green: 0.12, blue: 0.22)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 8, y: h * 0.62))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.46))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.46))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.62))
        context.fill(himTorso, with: .color(Color(red: 0.18, green: 0.15, blue: 0.28)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.38, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.48, green: 0.38, blue: 0.30)))

        // Her — leaning slightly into him
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 5, y: h * 0.78))
        herLegs.addLine(to: CGPoint(x: herX - 2, y: h * 0.63))
        herLegs.addLine(to: CGPoint(x: herX + 4, y: h * 0.63))
        herLegs.addLine(to: CGPoint(x: herX + 7, y: h * 0.78))
        context.fill(herLegs, with: .color(Color(red: 0.20, green: 0.16, blue: 0.28)))

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 7, y: h * 0.63))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.47))
        herTorso.addLine(to: CGPoint(x: herX + 6, y: h * 0.47))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.63))
        context.fill(herTorso, with: .color(Color(red: 0.26, green: 0.20, blue: 0.35)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 7, y: h * 0.39, width: 13, height: 15))
        context.fill(herHead, with: .color(Color(red: 0.55, green: 0.44, blue: 0.34)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 7, y: h * 0.44))
        hair.addQuadCurve(to: CGPoint(x: herX + 6, y: h * 0.44),
                          control: CGPoint(x: herX, y: h * 0.36))
        hair.addLine(to: CGPoint(x: herX + 8, y: h * 0.49))
        hair.addLine(to: CGPoint(x: herX - 9, y: h * 0.49))
        context.fill(hair, with: .color(Color(red: 0.28, green: 0.18, blue: 0.10)))

        // His arm around her shoulders
        var arm = Path()
        arm.move(to: CGPoint(x: himX + 6, y: h * 0.50))
        arm.addQuadCurve(to: CGPoint(x: herX - 2, y: h * 0.50),
                         control: CGPoint(x: (himX + herX) / 2, y: h * 0.47))
        context.stroke(arm, with: .color(Color(red: 0.38, green: 0.30, blue: 0.45).opacity(0.6)), lineWidth: 2.5)

        // Hands connected
        var hands = Path()
        hands.move(to: CGPoint(x: himX + 4, y: h * 0.74))
        hands.addLine(to: CGPoint(x: herX - 3, y: h * 0.74))
        context.stroke(hands, with: .color(Color(red: 0.45, green: 0.38, blue: 0.50).opacity(0.4)), lineWidth: 2)
    }

    func drawStars(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        let stars: [(Double, Double, Double, Double)] = [
            (0.03, 0.04, 1.0, 0.6), (0.08, 0.15, 1.3, 0.8), (0.14, 0.06, 0.8, 0.5),
            (0.10, 0.28, 1.1, 0.4), (0.20, 0.10, 0.9, 0.7), (0.18, 0.35, 1.2, 0.5),
            (0.25, 0.04, 1.4, 0.8), (0.28, 0.20, 0.7, 0.4), (0.32, 0.30, 1.0, 0.6),
            (0.36, 0.08, 0.9, 0.5), (0.40, 0.22, 1.3, 0.7), (0.44, 0.12, 0.8, 0.4),
            (0.48, 0.32, 1.1, 0.5), (0.52, 0.05, 1.2, 0.7), (0.56, 0.18, 0.7, 0.3),
            (0.60, 0.28, 1.0, 0.6), (0.64, 0.08, 1.4, 0.8), (0.68, 0.15, 0.9, 0.5),
            (0.72, 0.34, 0.8, 0.4), (0.76, 0.06, 1.1, 0.7), (0.80, 0.24, 1.3, 0.6),
            (0.84, 0.10, 0.7, 0.4), (0.88, 0.30, 1.0, 0.5), (0.92, 0.04, 1.2, 0.7),
            (0.96, 0.20, 0.8, 0.5), (0.15, 0.42, 1.1, 0.3), (0.35, 0.48, 0.9, 0.4),
            (0.55, 0.45, 0.8, 0.3), (0.75, 0.50, 1.0, 0.4), (0.90, 0.42, 1.2, 0.5),
            (0.05, 0.55, 0.7, 0.3), (0.25, 0.58, 1.1, 0.4), (0.45, 0.52, 0.9, 0.3),
            (0.65, 0.56, 1.3, 0.5), (0.85, 0.54, 0.8, 0.4),
        ]
        for (sx, sy, sr, op) in stars {
            var s = Path()
            s.addEllipse(in: CGRect(x: w * sx, y: h * sy, width: sr, height: sr))
            context.fill(s, with: .color(.white.opacity(op)))
        }

        // One brighter star on the horizon — what's ahead
        var bright = Path()
        bright.addEllipse(in: CGRect(x: w * 0.50 - 1.5, y: h * 0.68, width: 3, height: 3))
        context.fill(bright, with: .color(.white.opacity(0.9)))
        var brightGlow = Path()
        brightGlow.addEllipse(in: CGRect(x: w * 0.50 - 8, y: h * 0.68 - 8, width: 18, height: 18))
        context.fill(brightGlow, with: .color(.white.opacity(0.06)))
    }
}
