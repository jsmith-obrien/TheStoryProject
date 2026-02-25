import SwiftUI

// MARK: - What She Doesn't Know Scene (Node 11)
// Warm amber — her, luminous, seen clearly
struct WhatSheDoesntKnowSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawFigure(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.08, green: 0.05, blue: 0.02)))
    }

    func drawFigure(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Just her — center frame, standing, looking away (toward camera/us)
        // The most clearly rendered figure in the whole app
        let herX = w * 0.50

        // Legs
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 8, y: h * 0.90))
        herLegs.addLine(to: CGPoint(x: herX - 4, y: h * 0.62))
        herLegs.addLine(to: CGPoint(x: herX + 4, y: h * 0.62))
        herLegs.addLine(to: CGPoint(x: herX + 8, y: h * 0.90))
        context.fill(herLegs, with: .color(Color(red: 0.28, green: 0.18, blue: 0.10)))

        // Torso
        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 12, y: h * 0.62))
        herTorso.addLine(to: CGPoint(x: herX - 8, y: h * 0.38))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.38))
        herTorso.addLine(to: CGPoint(x: herX + 12, y: h * 0.62))
        context.fill(herTorso, with: .color(Color(red: 0.48, green: 0.28, blue: 0.16)))

        // Head
        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 10, y: h * 0.26, width: 20, height: 22))
        context.fill(herHead, with: .color(Color(red: 0.82, green: 0.64, blue: 0.46)))

        // Hair — fuller, more detail than other scenes
        var hair = Path()
        hair.move(to: CGPoint(x: herX - 10, y: h * 0.33))
        hair.addQuadCurve(to: CGPoint(x: herX + 10, y: h * 0.33),
                          control: CGPoint(x: herX, y: h * 0.22))
        hair.addQuadCurve(to: CGPoint(x: herX + 14, y: h * 0.44),
                          control: CGPoint(x: herX + 14, y: h * 0.38))
        hair.addLine(to: CGPoint(x: herX - 14, y: h * 0.44))
        hair.addQuadCurve(to: CGPoint(x: herX - 10, y: h * 0.33),
                          control: CGPoint(x: herX - 14, y: h * 0.38))
        context.fill(hair, with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))

        // Arms — relaxed at sides
        var armL = Path()
        armL.move(to: CGPoint(x: herX - 10, y: h * 0.44))
        armL.addQuadCurve(to: CGPoint(x: herX - 14, y: h * 0.60),
                          control: CGPoint(x: herX - 16, y: h * 0.52))
        context.stroke(armL, with: .color(Color(red: 0.68, green: 0.50, blue: 0.36)), lineWidth: 3)

        var armR = Path()
        armR.move(to: CGPoint(x: herX + 10, y: h * 0.44))
        armR.addQuadCurve(to: CGPoint(x: herX + 14, y: h * 0.60),
                          control: CGPoint(x: herX + 16, y: h * 0.52))
        context.stroke(armR, with: .color(Color(red: 0.68, green: 0.50, blue: 0.36)), lineWidth: 3)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Warm glow radiating from her — she is the light source
        var innerGlow = Path()
        innerGlow.addEllipse(in: CGRect(x: w * 0.35, y: h * 0.25, width: w * 0.30, height: h * 0.55))
        context.fill(innerGlow, with: .color(Color(red: 1.0, green: 0.78, blue: 0.40).opacity(0.10)))

        var outerGlow = Path()
        outerGlow.addEllipse(in: CGRect(x: w * 0.20, y: h * 0.10, width: w * 0.60, height: h * 0.80))
        context.fill(outerGlow, with: .color(Color(red: 1.0, green: 0.72, blue: 0.30).opacity(0.05)))

        // Subtle radial lines — like she's luminous
        for i in 0..<8 {
            var ray = Path()
            let angle = Double(i) * .pi / 4
            let cx = w * 0.50
            let cy = h * 0.48
            ray.move(to: CGPoint(x: cx + cos(angle) * 30, y: cy + sin(angle) * 30))
            ray.addLine(to: CGPoint(x: cx + cos(angle) * 120, y: cy + sin(angle) * 100))
            context.stroke(ray, with: .color(Color(red: 1.0, green: 0.80, blue: 0.40).opacity(0.03)), lineWidth: 2)
        }
    }
}
