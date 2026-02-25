import SwiftUI

// MARK: - Kitchen Scene (Node 1)
// Warm amber — cooking dinner, intimacy, the kiss
struct KitchenSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawCabinets(context: context, size: size)
            drawCounter(context: context, size: size)
            drawStove(context: context, size: size)
            drawSteam(context: context, size: size)
            drawFigures(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.10, green: 0.06, blue: 0.02)))

        // Warm wall
        var wall = Path()
        wall.addRect(CGRect(x: 0, y: 0, width: w, height: h * 0.75))
        context.fill(wall, with: .color(Color(red: 0.14, green: 0.09, blue: 0.04)))
    }

    func drawCabinets(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        let cabinetColor = Color(red: 0.20, green: 0.14, blue: 0.07)
        let trimColor = Color(red: 0.26, green: 0.18, blue: 0.09)

        // Upper cabinets
        for i in 0..<3 {
            let cx = w * 0.08 + Double(i) * w * 0.14
            var cab = Path()
            cab.addRoundedRect(in: CGRect(x: cx, y: h * 0.08, width: w * 0.12, height: h * 0.22),
                               cornerSize: CGSize(width: 2, height: 2))
            context.fill(cab, with: .color(cabinetColor))
            context.stroke(cab, with: .color(trimColor), lineWidth: 1)

            // Knob
            var knob = Path()
            knob.addEllipse(in: CGRect(x: cx + w * 0.06 - 2, y: h * 0.22, width: 4, height: 4))
            context.fill(knob, with: .color(Color(red: 0.70, green: 0.55, blue: 0.30).opacity(0.6)))
        }

        // Right side upper cabinets
        for i in 0..<2 {
            let cx = w * 0.62 + Double(i) * w * 0.14
            var cab = Path()
            cab.addRoundedRect(in: CGRect(x: cx, y: h * 0.08, width: w * 0.12, height: h * 0.22),
                               cornerSize: CGSize(width: 2, height: 2))
            context.fill(cab, with: .color(cabinetColor))
            context.stroke(cab, with: .color(trimColor), lineWidth: 1)

            var knob = Path()
            knob.addEllipse(in: CGRect(x: cx + w * 0.06 - 2, y: h * 0.22, width: 4, height: 4))
            context.fill(knob, with: .color(Color(red: 0.70, green: 0.55, blue: 0.30).opacity(0.6)))
        }
    }

    func drawCounter(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Countertop
        var counter = Path()
        counter.addRect(CGRect(x: 0, y: h * 0.55, width: w, height: h * 0.04))
        context.fill(counter, with: .color(Color(red: 0.25, green: 0.18, blue: 0.10)))

        // Lower cabinets
        var lower = Path()
        lower.addRect(CGRect(x: 0, y: h * 0.59, width: w * 0.40, height: h * 0.24))
        context.fill(lower, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

        var lowerR = Path()
        lowerR.addRect(CGRect(x: w * 0.60, y: h * 0.59, width: w * 0.40, height: h * 0.24))
        context.fill(lowerR, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

        // Floor
        var floor = Path()
        floor.addRect(CGRect(x: 0, y: h * 0.83, width: w, height: h * 0.17))
        context.fill(floor, with: .color(Color(red: 0.12, green: 0.07, blue: 0.03)))

        // Floor tile lines
        for i in 0..<4 {
            var tile = Path()
            let ty = h * 0.83 + Double(i) * h * 0.04
            tile.move(to: CGPoint(x: 0, y: ty))
            tile.addLine(to: CGPoint(x: w, y: ty))
            context.stroke(tile, with: .color(Color(red: 0.16, green: 0.10, blue: 0.05).opacity(0.5)), lineWidth: 0.5)
        }
    }

    func drawStove(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Stove/range
        var stove = Path()
        stove.addRoundedRect(in: CGRect(x: w * 0.15, y: h * 0.36, width: w * 0.18, height: h * 0.19),
                             cornerSize: CGSize(width: 2, height: 2))
        context.fill(stove, with: .color(Color(red: 0.16, green: 0.11, blue: 0.06)))

        // Burner glow
        var burner = Path()
        burner.addEllipse(in: CGRect(x: w * 0.20, y: h * 0.38, width: w * 0.08, height: h * 0.06))
        context.fill(burner, with: .color(Color(red: 0.90, green: 0.40, blue: 0.10).opacity(0.25)))

        var burnerCore = Path()
        burnerCore.addEllipse(in: CGRect(x: w * 0.22, y: h * 0.39, width: w * 0.04, height: h * 0.04))
        context.fill(burnerCore, with: .color(Color(red: 1.0, green: 0.50, blue: 0.15).opacity(0.35)))

        // Pan
        var pan = Path()
        pan.addEllipse(in: CGRect(x: w * 0.19, y: h * 0.36, width: w * 0.10, height: h * 0.05))
        context.fill(pan, with: .color(Color(red: 0.22, green: 0.18, blue: 0.14)))
        // Pan handle
        var handle = Path()
        handle.move(to: CGPoint(x: w * 0.29, y: h * 0.385))
        handle.addLine(to: CGPoint(x: w * 0.36, y: h * 0.38))
        context.stroke(handle, with: .color(Color(red: 0.28, green: 0.22, blue: 0.16)), lineWidth: 3)
    }

    func drawSteam(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var ctx = context
        ctx.opacity = 0.15
        for i in 0..<5 {
            var steam = Path()
            let sx = w * 0.23 + Double(i % 3) * 6
            let sy = h * 0.34 - Double(i) * 14
            steam.addEllipse(in: CGRect(x: sx - 5, y: sy - 5,
                                        width: 10 + Double(i) * 3, height: 8 + Double(i) * 2))
            ctx.fill(steam, with: .color(Color.white.opacity(0.15 - Double(i) * 0.02)))
        }
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Him — standing near stove, turned slightly toward her
        let himX = w * 0.38

        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 7, y: h * 0.83))
        himLegs.addLine(to: CGPoint(x: himX - 3, y: h * 0.66))
        himLegs.addLine(to: CGPoint(x: himX + 5, y: h * 0.66))
        himLegs.addLine(to: CGPoint(x: himX + 9, y: h * 0.83))
        context.fill(himLegs, with: .color(Color(red: 0.20, green: 0.14, blue: 0.08)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 9, y: h * 0.66))
        himTorso.addLine(to: CGPoint(x: himX - 7, y: h * 0.46))
        himTorso.addLine(to: CGPoint(x: himX + 9, y: h * 0.46))
        himTorso.addLine(to: CGPoint(x: himX + 11, y: h * 0.66))
        context.fill(himTorso, with: .color(Color(red: 0.26, green: 0.18, blue: 0.10)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 9, y: h * 0.37, width: 18, height: 20))
        context.fill(himHead, with: .color(Color(red: 0.72, green: 0.55, blue: 0.40)))

        // His arm reaching toward stove
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX - 7, y: h * 0.52))
        himArm.addQuadCurve(to: CGPoint(x: himX - 18, y: h * 0.46),
                            control: CGPoint(x: himX - 14, y: h * 0.48))
        context.stroke(himArm, with: .color(Color(red: 0.55, green: 0.40, blue: 0.28)), lineWidth: 3)

        // Her — walking past, close
        let herX = w * 0.52

        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 6, y: h * 0.83))
        herLegs.addLine(to: CGPoint(x: herX - 2, y: h * 0.67))
        herLegs.addLine(to: CGPoint(x: herX + 4, y: h * 0.67))
        herLegs.addLine(to: CGPoint(x: herX + 8, y: h * 0.83))
        context.fill(herLegs, with: .color(Color(red: 0.28, green: 0.16, blue: 0.08)))

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 8, y: h * 0.67))
        herTorso.addLine(to: CGPoint(x: herX - 6, y: h * 0.48))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.48))
        herTorso.addLine(to: CGPoint(x: herX + 10, y: h * 0.67))
        context.fill(herTorso, with: .color(Color(red: 0.45, green: 0.25, blue: 0.14)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 8, y: h * 0.39, width: 16, height: 18))
        context.fill(herHead, with: .color(Color(red: 0.80, green: 0.62, blue: 0.45)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 8, y: h * 0.44))
        hair.addQuadCurve(to: CGPoint(x: herX + 8, y: h * 0.44),
                          control: CGPoint(x: herX, y: h * 0.36))
        hair.addLine(to: CGPoint(x: herX + 10, y: h * 0.50))
        hair.addLine(to: CGPoint(x: herX - 10, y: h * 0.50))
        context.fill(hair, with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))

        // Her arm — reaching back toward him
        var herArm = Path()
        herArm.move(to: CGPoint(x: herX - 6, y: h * 0.54))
        herArm.addQuadCurve(to: CGPoint(x: himX + 8, y: h * 0.58),
                            control: CGPoint(x: herX - 12, y: h * 0.58))
        context.stroke(herArm, with: .color(Color(red: 0.65, green: 0.48, blue: 0.33)), lineWidth: 2.5)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Overhead warm glow
        var glow = Path()
        glow.addEllipse(in: CGRect(x: w * 0.25, y: -h * 0.05, width: w * 0.50, height: h * 0.40))
        context.fill(glow, with: .color(Color(red: 1.0, green: 0.72, blue: 0.30).opacity(0.12)))

        var innerGlow = Path()
        innerGlow.addEllipse(in: CGRect(x: w * 0.38, y: h * 0.0, width: w * 0.24, height: h * 0.18))
        context.fill(innerGlow, with: .color(Color(red: 1.0, green: 0.80, blue: 0.45).opacity(0.18)))
    }
}
