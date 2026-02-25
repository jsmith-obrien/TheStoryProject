import SwiftUI

// MARK: - First House Scene (Node 4)
// Warm amber — her savings, stability, a "we"
struct FirstHouseSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawHouse(context: context, size: size)
            drawYard(context: context, size: size)
            drawFigures(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(sky, with: .color(Color(red: 0.06, green: 0.04, blue: 0.02)))

        // Dusk gradient at horizon
        var horizon = Path()
        horizon.addRect(CGRect(x: 0, y: h * 0.20, width: w, height: h * 0.15))
        context.fill(horizon, with: .color(Color(red: 0.18, green: 0.10, blue: 0.04).opacity(0.4)))
    }

    func drawHouse(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // House body
        var house = Path()
        house.addRect(CGRect(x: w * 0.25, y: h * 0.35, width: w * 0.50, height: h * 0.42))
        context.fill(house, with: .color(Color(red: 0.16, green: 0.12, blue: 0.07)))

        // Roof
        var roof = Path()
        roof.move(to: CGPoint(x: w * 0.22, y: h * 0.35))
        roof.addLine(to: CGPoint(x: w * 0.50, y: h * 0.15))
        roof.addLine(to: CGPoint(x: w * 0.78, y: h * 0.35))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.12, green: 0.08, blue: 0.04)))

        // Siding lines
        for i in 0..<10 {
            var siding = Path()
            let sy = h * 0.35 + Double(i) * (h * 0.42 / 10)
            siding.move(to: CGPoint(x: w * 0.25, y: sy))
            siding.addLine(to: CGPoint(x: w * 0.75, y: sy))
            context.stroke(siding, with: .color(Color(red: 0.20, green: 0.15, blue: 0.08).opacity(0.4)), lineWidth: 0.5)
        }

        // Front door
        var door = Path()
        door.addRoundedRect(in: CGRect(x: w * 0.45, y: h * 0.52, width: w * 0.10, height: h * 0.25),
                            cornerSize: CGSize(width: 2, height: 2))
        context.fill(door, with: .color(Color(red: 0.30, green: 0.18, blue: 0.08)))
        // Knob
        var knob = Path()
        knob.addEllipse(in: CGRect(x: w * 0.46, y: h * 0.64, width: 4, height: 4))
        context.fill(knob, with: .color(Color(red: 0.75, green: 0.58, blue: 0.30)))

        // Windows
        for wx in [w * 0.30, w * 0.60] {
            var win = Path()
            win.addRoundedRect(in: CGRect(x: wx, y: h * 0.42, width: w * 0.10, height: h * 0.12),
                               cornerSize: CGSize(width: 1, height: 1))
            context.fill(win, with: .color(Color(red: 0.85, green: 0.65, blue: 0.30).opacity(0.40)))
            context.stroke(win, with: .color(Color(red: 0.22, green: 0.16, blue: 0.08)), lineWidth: 1)
            // Window cross
            var cross = Path()
            cross.move(to: CGPoint(x: wx + w * 0.05, y: h * 0.42))
            cross.addLine(to: CGPoint(x: wx + w * 0.05, y: h * 0.54))
            context.stroke(cross, with: .color(Color(red: 0.22, green: 0.16, blue: 0.08)), lineWidth: 1)
        }

        // Chimney
        var chimney = Path()
        chimney.addRect(CGRect(x: w * 0.62, y: h * 0.12, width: w * 0.06, height: h * 0.16))
        context.fill(chimney, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))
    }

    func drawYard(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Ground
        var ground = Path()
        ground.addRect(CGRect(x: 0, y: h * 0.77, width: w, height: h * 0.23))
        context.fill(ground, with: .color(Color(red: 0.08, green: 0.06, blue: 0.03)))

        // Path to door
        var path = Path()
        path.move(to: CGPoint(x: w * 0.44, y: h * 0.77))
        path.addQuadCurve(to: CGPoint(x: w * 0.48, y: h * 0.95),
                          control: CGPoint(x: w * 0.42, y: h * 0.86))
        path.addLine(to: CGPoint(x: w * 0.55, y: h * 0.95))
        path.addQuadCurve(to: CGPoint(x: w * 0.56, y: h * 0.77),
                          control: CGPoint(x: w * 0.58, y: h * 0.86))
        context.fill(path, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures standing together in front of the house, looking at it
        let himX = w * 0.46
        let herX = w * 0.54

        // Him
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 6, y: h * 0.95))
        himLegs.addLine(to: CGPoint(x: himX - 2, y: h * 0.82))
        himLegs.addLine(to: CGPoint(x: himX + 4, y: h * 0.82))
        himLegs.addLine(to: CGPoint(x: himX + 8, y: h * 0.95))
        context.fill(himLegs, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 8, y: h * 0.82))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.66))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.66))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.82))
        context.fill(himTorso, with: .color(Color(red: 0.20, green: 0.14, blue: 0.08)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.58, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.65, green: 0.50, blue: 0.36)))

        // Her
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 5, y: h * 0.95))
        herLegs.addLine(to: CGPoint(x: herX - 1, y: h * 0.82))
        herLegs.addLine(to: CGPoint(x: herX + 3, y: h * 0.82))
        herLegs.addLine(to: CGPoint(x: herX + 7, y: h * 0.95))
        context.fill(herLegs, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 7, y: h * 0.82))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.67))
        herTorso.addLine(to: CGPoint(x: herX + 5, y: h * 0.67))
        herTorso.addLine(to: CGPoint(x: herX + 7, y: h * 0.82))
        context.fill(herTorso, with: .color(Color(red: 0.38, green: 0.22, blue: 0.12)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 6, y: h * 0.59, width: 12, height: 15))
        context.fill(herHead, with: .color(Color(red: 0.75, green: 0.58, blue: 0.42)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 6, y: h * 0.64))
        hair.addQuadCurve(to: CGPoint(x: herX + 6, y: h * 0.64),
                          control: CGPoint(x: herX, y: h * 0.56))
        hair.addLine(to: CGPoint(x: herX + 8, y: h * 0.69))
        hair.addLine(to: CGPoint(x: herX - 8, y: h * 0.69))
        context.fill(hair, with: .color(Color(red: 0.32, green: 0.20, blue: 0.10)))

        // His arm around her
        var arm = Path()
        arm.move(to: CGPoint(x: himX + 6, y: h * 0.70))
        arm.addQuadCurve(to: CGPoint(x: herX - 2, y: h * 0.72),
                         control: CGPoint(x: (himX + herX) / 2, y: h * 0.68))
        context.stroke(arm, with: .color(Color(red: 0.50, green: 0.38, blue: 0.26)), lineWidth: 2.5)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Porch light glow
        var porch = Path()
        porch.addEllipse(in: CGRect(x: w * 0.44, y: h * 0.46, width: w * 0.12, height: h * 0.16))
        context.fill(porch, with: .color(Color(red: 1.0, green: 0.75, blue: 0.35).opacity(0.12)))

        // Window glow spill
        var windowGlow = Path()
        windowGlow.addEllipse(in: CGRect(x: w * 0.25, y: h * 0.38, width: w * 0.20, height: h * 0.22))
        context.fill(windowGlow, with: .color(Color(red: 1.0, green: 0.70, blue: 0.30).opacity(0.05)))
    }
}
