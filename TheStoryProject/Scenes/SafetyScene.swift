import SwiftUI

// MARK: - Safety Scene (Node 12)
// Deep space — vast, the word named, a boy who moved around finding home
struct SafetySceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSpace(context: context, size: size)
            drawNebula(context: context, size: size)
            drawFigures(context: context, size: size)
            drawStars(context: context, size: size)
        }
    }

    func drawSpace(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.02, green: 0.02, blue: 0.06)))
    }

    func drawNebula(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Subtle nebula — deep blues and purples, vast
        var neb1 = Path()
        neb1.addEllipse(in: CGRect(x: w * 0.10, y: h * 0.20, width: w * 0.50, height: h * 0.40))
        context.fill(neb1, with: .color(Color(red: 0.10, green: 0.08, blue: 0.20).opacity(0.25)))

        var neb2 = Path()
        neb2.addEllipse(in: CGRect(x: w * 0.40, y: h * 0.30, width: w * 0.45, height: h * 0.35))
        context.fill(neb2, with: .color(Color(red: 0.08, green: 0.06, blue: 0.18).opacity(0.20)))

        var neb3 = Path()
        neb3.addEllipse(in: CGRect(x: w * 0.25, y: h * 0.50, width: w * 0.30, height: h * 0.25))
        context.fill(neb3, with: .color(Color(red: 0.12, green: 0.10, blue: 0.25).opacity(0.15)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two small figures — standing together in vast emptiness
        // Not alone. That's the point.
        let himX = w * 0.47
        let herX = w * 0.53

        // Ground line — barely there
        var ground = Path()
        ground.move(to: CGPoint(x: w * 0.30, y: h * 0.82))
        ground.addLine(to: CGPoint(x: w * 0.70, y: h * 0.82))
        context.stroke(ground, with: .color(Color(red: 0.20, green: 0.20, blue: 0.35).opacity(0.15)), lineWidth: 0.5)

        // Him
        var himBody = Path()
        himBody.move(to: CGPoint(x: himX - 5, y: h * 0.82))
        himBody.addLine(to: CGPoint(x: himX - 3, y: h * 0.68))
        himBody.addLine(to: CGPoint(x: himX + 3, y: h * 0.68))
        himBody.addLine(to: CGPoint(x: himX + 5, y: h * 0.82))
        context.fill(himBody, with: .color(Color(red: 0.20, green: 0.18, blue: 0.30)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 5, y: h * 0.62, width: 10, height: 12))
        context.fill(himHead, with: .color(Color(red: 0.50, green: 0.40, blue: 0.32)))

        // Her
        var herBody = Path()
        herBody.move(to: CGPoint(x: herX - 5, y: h * 0.82))
        herBody.addLine(to: CGPoint(x: herX - 3, y: h * 0.69))
        herBody.addLine(to: CGPoint(x: herX + 3, y: h * 0.69))
        herBody.addLine(to: CGPoint(x: herX + 5, y: h * 0.82))
        context.fill(herBody, with: .color(Color(red: 0.30, green: 0.22, blue: 0.38)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 5, y: h * 0.63, width: 9, height: 11))
        context.fill(herHead, with: .color(Color(red: 0.58, green: 0.45, blue: 0.35)))

        // Hands connected — small detail
        var hands = Path()
        hands.move(to: CGPoint(x: himX + 3, y: h * 0.76))
        hands.addLine(to: CGPoint(x: herX - 3, y: h * 0.76))
        context.stroke(hands, with: .color(Color(red: 0.45, green: 0.38, blue: 0.50).opacity(0.5)), lineWidth: 2)
    }

    func drawStars(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Dense starfield — they are small in something vast
        let stars: [(Double, Double, Double, Double)] = [
            (0.05, 0.05, 1.2, 0.7), (0.12, 0.12, 0.8, 0.5), (0.08, 0.30, 1.0, 0.6),
            (0.18, 0.08, 1.4, 0.8), (0.25, 0.22, 0.9, 0.4), (0.30, 0.05, 1.1, 0.6),
            (0.35, 0.35, 0.7, 0.3), (0.42, 0.10, 1.3, 0.7), (0.48, 0.28, 0.8, 0.5),
            (0.55, 0.06, 1.0, 0.6), (0.58, 0.18, 1.2, 0.4), (0.62, 0.38, 0.9, 0.5),
            (0.68, 0.08, 1.1, 0.7), (0.72, 0.25, 0.7, 0.3), (0.78, 0.12, 1.3, 0.6),
            (0.82, 0.32, 1.0, 0.5), (0.85, 0.05, 0.8, 0.4), (0.90, 0.20, 1.2, 0.7),
            (0.95, 0.15, 0.9, 0.5), (0.15, 0.45, 1.1, 0.4), (0.38, 0.50, 0.8, 0.3),
            (0.55, 0.42, 1.0, 0.5), (0.72, 0.48, 0.7, 0.4), (0.88, 0.40, 1.2, 0.6),
            (0.22, 0.55, 0.9, 0.3), (0.45, 0.52, 1.1, 0.4), (0.65, 0.55, 0.8, 0.5),
            (0.08, 0.60, 1.0, 0.3), (0.50, 0.58, 0.7, 0.4), (0.80, 0.56, 1.3, 0.5),
        ]
        for (sx, sy, sr, op) in stars {
            var s = Path()
            s.addEllipse(in: CGRect(x: w * sx, y: h * sy, width: sr, height: sr))
            context.fill(s, with: .color(.white.opacity(op)))
        }
    }
}
