import SwiftUI

// MARK: - Playa del Carmen Scene (Node 7)
// Teal rain palette but warm — beach, sun, before the hard chapter
struct PlayaSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawOcean(context: context, size: size)
            drawBeach(context: context, size: size)
            drawPalmTrees(context: context, size: size)
            drawFigures(context: context, size: size)
            drawSunlight(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h * 0.40))
        context.fill(sky, with: .color(Color(red: 0.04, green: 0.10, blue: 0.18)))

        // Sunset hint at horizon
        var sunset = Path()
        sunset.addRect(CGRect(x: 0, y: h * 0.30, width: w, height: h * 0.10))
        context.fill(sunset, with: .color(Color(red: 0.15, green: 0.12, blue: 0.18).opacity(0.4)))

        // Stars — tropical sky
        let stars: [(Double, Double, Double)] = [
            (0.10, 0.05, 1.0), (0.25, 0.08, 0.8), (0.40, 0.03, 1.2),
            (0.58, 0.10, 0.7), (0.75, 0.06, 0.9), (0.88, 0.04, 1.1),
        ]
        for (sx, sy, sr) in stars {
            var s = Path()
            s.addEllipse(in: CGRect(x: w * sx, y: h * sy, width: sr, height: sr))
            context.fill(s, with: .color(.white.opacity(0.4)))
        }
    }

    func drawOcean(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Ocean
        var ocean = Path()
        ocean.addRect(CGRect(x: 0, y: h * 0.38, width: w, height: h * 0.22))
        context.fill(ocean, with: .color(Color(red: 0.04, green: 0.12, blue: 0.22)))

        // Waves / foam line
        var foam = Path()
        foam.move(to: CGPoint(x: 0, y: h * 0.58))
        for i in 0..<10 {
            let fx = Double(i) * w / 10
            foam.addQuadCurve(to: CGPoint(x: fx + w / 10, y: h * 0.58),
                              control: CGPoint(x: fx + w / 20, y: h * 0.56))
        }
        foam.addLine(to: CGPoint(x: w, y: h * 0.60))
        foam.addLine(to: CGPoint(x: 0, y: h * 0.60))
        context.fill(foam, with: .color(Color.white.opacity(0.08)))

        // Water reflections
        for i in 0..<6 {
            var ref = Path()
            let ry = h * 0.42 + Double(i) * h * 0.025
            ref.move(to: CGPoint(x: w * 0.10 + Double(i) * 20, y: ry))
            ref.addLine(to: CGPoint(x: w * 0.10 + Double(i) * 20 + 35, y: ry))
            context.stroke(ref, with: .color(Color(red: 0.25, green: 0.50, blue: 0.65).opacity(0.12)), lineWidth: 1)
        }
    }

    func drawBeach(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Sand
        var sand = Path()
        sand.move(to: CGPoint(x: 0, y: h * 0.58))
        sand.addQuadCurve(to: CGPoint(x: w, y: h * 0.60),
                          control: CGPoint(x: w * 0.50, y: h * 0.56))
        sand.addLine(to: CGPoint(x: w, y: h))
        sand.addLine(to: CGPoint(x: 0, y: h))
        context.fill(sand, with: .color(Color(red: 0.12, green: 0.10, blue: 0.07)))
    }

    func drawPalmTrees(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Left palm
        var trunk1 = Path()
        trunk1.move(to: CGPoint(x: w * 0.12, y: h * 0.65))
        trunk1.addQuadCurve(to: CGPoint(x: w * 0.15, y: h * 0.15),
                            control: CGPoint(x: w * 0.08, y: h * 0.40))
        context.stroke(trunk1, with: .color(Color(red: 0.20, green: 0.15, blue: 0.08)), lineWidth: 4)

        // Fronds
        let frondBase = CGPoint(x: w * 0.15, y: h * 0.15)
        let frondAngles: [(Double, Double, Double)] = [
            (-40, 70, 0.6), (-20, 60, 0.5), (10, 65, 0.55),
            (30, 55, 0.45), (50, 50, 0.4), (-50, 45, 0.4),
        ]
        for (angle, length, op) in frondAngles {
            var frond = Path()
            let rad = angle * .pi / 180
            let endX = frondBase.x + cos(rad) * length
            let endY = frondBase.y + sin(rad) * length * 0.5 - 10
            frond.move(to: frondBase)
            frond.addQuadCurve(to: CGPoint(x: endX, y: endY),
                               control: CGPoint(x: (frondBase.x + endX) / 2,
                                                y: min(frondBase.y, endY) - 15))
            context.stroke(frond, with: .color(Color(red: 0.12, green: 0.22, blue: 0.10).opacity(op)), lineWidth: 3)
        }

        // Right palm — smaller, farther
        var trunk2 = Path()
        trunk2.move(to: CGPoint(x: w * 0.85, y: h * 0.62))
        trunk2.addQuadCurve(to: CGPoint(x: w * 0.82, y: h * 0.22),
                            control: CGPoint(x: w * 0.88, y: h * 0.42))
        context.stroke(trunk2, with: .color(Color(red: 0.18, green: 0.13, blue: 0.07)), lineWidth: 3)
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures on beach — relaxed, close, watching the water
        let himX = w * 0.46
        let herX = w * 0.54

        // Him — sitting
        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 8, y: h * 0.72))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.58))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.58))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.72))
        context.fill(himTorso, with: .color(Color(red: 0.18, green: 0.22, blue: 0.30)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.50, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.65, green: 0.50, blue: 0.36)))

        // Legs stretched out
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 4, y: h * 0.72))
        himLegs.addLine(to: CGPoint(x: himX - 14, y: h * 0.78))
        context.stroke(himLegs, with: .color(Color(red: 0.55, green: 0.42, blue: 0.30)), lineWidth: 4)

        // Her — leaning against him
        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 6, y: h * 0.72))
        herTorso.addLine(to: CGPoint(x: herX - 4, y: h * 0.58))
        herTorso.addLine(to: CGPoint(x: herX + 6, y: h * 0.58))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.72))
        context.fill(herTorso, with: .color(Color(red: 0.40, green: 0.25, blue: 0.30)))

        var herHead = Path()
        // Leaning toward him
        herHead.addEllipse(in: CGRect(x: herX - 8, y: h * 0.50, width: 13, height: 15))
        context.fill(herHead, with: .color(Color(red: 0.75, green: 0.58, blue: 0.42)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 8, y: h * 0.55))
        hair.addQuadCurve(to: CGPoint(x: herX + 5, y: h * 0.55),
                          control: CGPoint(x: herX - 2, y: h * 0.47))
        hair.addLine(to: CGPoint(x: herX + 7, y: h * 0.60))
        hair.addLine(to: CGPoint(x: herX - 10, y: h * 0.60))
        context.fill(hair, with: .color(Color(red: 0.30, green: 0.18, blue: 0.10)))
    }

    func drawSunlight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Moon/star reflection on water
        var moonGlow = Path()
        moonGlow.addEllipse(in: CGRect(x: w * 0.55, y: h * 0.36, width: w * 0.15, height: h * 0.08))
        context.fill(moonGlow, with: .color(Color(red: 0.50, green: 0.70, blue: 0.85).opacity(0.10)))

        // General ambient warmth
        var ambient = Path()
        ambient.addEllipse(in: CGRect(x: w * 0.30, y: h * 0.40, width: w * 0.40, height: h * 0.40))
        context.fill(ambient, with: .color(Color(red: 0.30, green: 0.55, blue: 0.70).opacity(0.04)))
    }
}
