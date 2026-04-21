import SwiftUI

// MARK: - Saint Paul Scene (Node 10)
// Golden — 4161 Saint Paul Blvd, the family in front, white picket fence, the .4 kid
struct SaintPaulSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawTrees(context: context, size: size)
            drawHouse(context: context, size: size)
            drawFence(context: context, size: size)
            drawFigures(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Day sky — blue gradient via stacked bands
        let bands: [(Double, Double, Color)] = [
            (0.00, 0.30, Color(red: 0.42, green: 0.66, blue: 0.88)),
            (0.30, 0.25, Color(red: 0.58, green: 0.76, blue: 0.92)),
            (0.55, 0.20, Color(red: 0.74, green: 0.86, blue: 0.94))
        ]
        for (yStart, height, color) in bands {
            var band = Path()
            band.addRect(CGRect(x: 0, y: h * yStart, width: w, height: h * height))
            context.fill(band, with: .color(color))
        }

        // Bright sun — upper right
        let sunCenter = CGPoint(x: w * 0.80, y: h * 0.14)
        for (r, op) in [(90.0, 0.10), (60.0, 0.22), (38.0, 0.45), (22.0, 0.85)] {
            var glow = Path()
            glow.addEllipse(in: CGRect(x: sunCenter.x - r, y: sunCenter.y - r, width: r * 2, height: r * 2))
            context.fill(glow, with: .color(Color(red: 1.0, green: 0.96, blue: 0.78).opacity(op)))
        }

        // Clouds
        let clouds: [(Double, Double, Double)] = [
            (0.18, 0.12, 1.0), (0.45, 0.08, 0.75), (0.62, 0.20, 0.6)
        ]
        for (cx, cy, scale) in clouds {
            drawCloud(context: context, at: CGPoint(x: w * cx, y: h * cy), scale: scale)
        }

        // Ground strip (grass) — beneath house base
        var grass = Path()
        grass.addRect(CGRect(x: 0, y: h * 0.70, width: w, height: h * 0.30))
        context.fill(grass, with: .color(Color(red: 0.42, green: 0.62, blue: 0.32)))
    }

    func drawCloud(context: GraphicsContext, at p: CGPoint, scale: Double) {
        let puffs: [(Double, Double, Double)] = [
            (-20, 0, 22), (-6, -9, 26), (8, -6, 24), (20, 2, 20), (2, 5, 22)
        ]
        for (dx, dy, r) in puffs {
            var puff = Path()
            let rr = r * scale
            puff.addEllipse(in: CGRect(x: p.x + dx * scale - rr, y: p.y + dy * scale - rr, width: rr * 2, height: rr * 2))
            context.fill(puff, with: .color(Color.white.opacity(0.85)))
        }
    }

    func drawTrees(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Trees flanking the house — simple trunks + layered canopies
        let trees: [(Double, Double)] = [
            (0.06, 1.0), (0.92, 1.0), (0.02, 0.72), (0.96, 0.78)
        ]
        for (cxRatio, scale) in trees {
            let cx = w * cxRatio
            let baseY = h * 0.72
            let trunkH = h * 0.22 * scale
            let trunkW = 10.0 * scale

            var trunk = Path()
            trunk.addRect(CGRect(x: cx - trunkW / 2, y: baseY - trunkH, width: trunkW, height: trunkH))
            context.fill(trunk, with: .color(Color(red: 0.35, green: 0.24, blue: 0.14)))

            let canopyTop = baseY - trunkH
            let layers: [(Double, Double, Double, Double)] = [
                (0, -20, 70, 60), (-18, -6, 58, 50), (16, -8, 56, 48), (0, 8, 64, 52)
            ]
            for (dx, dy, cw, ch) in layers {
                var canopy = Path()
                let ccw = cw * scale, cch = ch * scale
                canopy.addEllipse(in: CGRect(x: cx + dx * scale - ccw / 2,
                                             y: canopyTop + dy * scale - cch / 2,
                                             width: ccw, height: cch))
                context.fill(canopy, with: .color(Color(red: 0.30, green: 0.52, blue: 0.26).opacity(0.85)))
            }
        }
    }

    func drawHouse(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Large 1929 house — gray siding
        var house = Path()
        house.addRect(CGRect(x: w * 0.18, y: h * 0.18, width: w * 0.64, height: h * 0.50))
        context.fill(house, with: .color(Color(red: 0.62, green: 0.62, blue: 0.62)))

        // Roof — dark charcoal
        var roof = Path()
        roof.move(to: CGPoint(x: w * 0.15, y: h * 0.18))
        roof.addLine(to: CGPoint(x: w * 0.50, y: h * 0.02))
        roof.addLine(to: CGPoint(x: w * 0.85, y: h * 0.18))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.22, green: 0.22, blue: 0.24)))

        // Siding
        for i in 0..<12 {
            var siding = Path()
            let sy = h * 0.18 + Double(i) * (h * 0.50 / 12)
            siding.move(to: CGPoint(x: w * 0.18, y: sy))
            siding.addLine(to: CGPoint(x: w * 0.82, y: sy))
            context.stroke(siding, with: .color(Color(red: 0.42, green: 0.42, blue: 0.42).opacity(0.5)), lineWidth: 0.5)
        }

        // Windows — second floor
        let secondFloorY = h * 0.22
        for i in 0..<4 {
            let wx = w * 0.24 + Double(i) * w * 0.14
            var win = Path()
            win.addRoundedRect(in: CGRect(x: wx, y: secondFloorY, width: w * 0.08, height: h * 0.10),
                               cornerSize: CGSize(width: 1, height: 1))
            context.fill(win, with: .color(Color(red: 0.38, green: 0.58, blue: 0.72).opacity(0.55)))
            context.stroke(win, with: .color(Color(red: 0.25, green: 0.25, blue: 0.26)), lineWidth: 1)
        }

        // First floor windows
        for wx in [w * 0.24, w * 0.60] {
            var win = Path()
            win.addRoundedRect(in: CGRect(x: wx, y: h * 0.40, width: w * 0.10, height: h * 0.12),
                               cornerSize: CGSize(width: 1, height: 1))
            context.fill(win, with: .color(Color(red: 0.38, green: 0.58, blue: 0.72).opacity(0.60)))
            context.stroke(win, with: .color(Color(red: 0.25, green: 0.25, blue: 0.26)), lineWidth: 1)
        }

        // Front door — black
        var door = Path()
        door.addRoundedRect(in: CGRect(x: w * 0.44, y: h * 0.38, width: w * 0.10, height: h * 0.30),
                            cornerSize: CGSize(width: 2, height: 2))
        context.fill(door, with: .color(Color(red: 0.05, green: 0.05, blue: 0.06)))
        var knob = Path()
        knob.addEllipse(in: CGRect(x: w * 0.455, y: h * 0.52, width: 4, height: 4))
        context.fill(knob, with: .color(Color(red: 0.85, green: 0.68, blue: 0.32)))

        // Front steps
        for i in 0..<3 {
            var step = Path()
            let sy = h * 0.68 + Double(i) * h * 0.02
            let inset = Double(i) * w * 0.01
            step.addRect(CGRect(x: w * 0.42 - inset, y: sy, width: w * 0.14 + inset * 2, height: h * 0.02))
            context.fill(step, with: .color(Color(red: 0.32, green: 0.32, blue: 0.34)))
        }

        // Chimney
        var chimney = Path()
        chimney.addRect(CGRect(x: w * 0.65, y: h * 0.02, width: w * 0.06, height: h * 0.14))
        context.fill(chimney, with: .color(Color(red: 0.28, green: 0.28, blue: 0.30)))
    }

    func drawFence(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // White picket fence — the callback she might not catch at first
        let fenceY = h * 0.76
        let fenceH = h * 0.08

        // Horizontal rails
        for ry in [fenceY + fenceH * 0.25, fenceY + fenceH * 0.75] {
            var rail = Path()
            rail.move(to: CGPoint(x: w * 0.05, y: ry))
            rail.addLine(to: CGPoint(x: w * 0.95, y: ry))
            context.stroke(rail, with: .color(Color.white.opacity(0.35)), lineWidth: 2)
        }

        // Pickets
        for i in 0..<20 {
            let px = w * 0.05 + Double(i) * (w * 0.90 / 20)
            var picket = Path()
            picket.move(to: CGPoint(x: px, y: fenceY + fenceH))
            picket.addLine(to: CGPoint(x: px, y: fenceY))
            // Pointed top
            picket.addLine(to: CGPoint(x: px + 2, y: fenceY - 4))
            picket.addLine(to: CGPoint(x: px + 4, y: fenceY))
            picket.addLine(to: CGPoint(x: px + 4, y: fenceY + fenceH))
            context.fill(picket, with: .color(Color.white.opacity(0.30)))
        }
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Four figures + dog in front of the house, behind the fence
        let startX = w * 0.35

        // Kid left (Audrey) — coral dress
        let k1X = startX
        var k1Body = Path()
        k1Body.move(to: CGPoint(x: k1X - 4, y: h * 0.74))
        k1Body.addLine(to: CGPoint(x: k1X - 3, y: h * 0.64))
        k1Body.addLine(to: CGPoint(x: k1X + 3, y: h * 0.64))
        k1Body.addLine(to: CGPoint(x: k1X + 4, y: h * 0.74))
        context.fill(k1Body, with: .color(Color(red: 0.92, green: 0.48, blue: 0.42)))
        var k1Head = Path()
        k1Head.addEllipse(in: CGRect(x: k1X - 5, y: h * 0.58, width: 10, height: 12))
        context.fill(k1Head, with: .color(Color(red: 0.92, green: 0.76, blue: 0.58)))

        // Him — navy
        let himX = startX + w * 0.08
        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 8, y: h * 0.74))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.54))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.54))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.74))
        context.fill(himTorso, with: .color(Color(red: 0.12, green: 0.22, blue: 0.46)))
        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.46, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.88, green: 0.72, blue: 0.54)))

        // Her — burgundy
        let herX = startX + w * 0.16
        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 7, y: h * 0.74))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.55))
        herTorso.addLine(to: CGPoint(x: herX + 5, y: h * 0.55))
        herTorso.addLine(to: CGPoint(x: herX + 7, y: h * 0.74))
        context.fill(herTorso, with: .color(Color(red: 0.58, green: 0.14, blue: 0.22)))
        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 6, y: h * 0.47, width: 12, height: 15))
        context.fill(herHead, with: .color(Color(red: 0.92, green: 0.76, blue: 0.58)))
        var hair = Path()
        hair.move(to: CGPoint(x: herX - 6, y: h * 0.52))
        hair.addQuadCurve(to: CGPoint(x: herX + 6, y: h * 0.52),
                          control: CGPoint(x: herX, y: h * 0.44))
        hair.addLine(to: CGPoint(x: herX + 8, y: h * 0.57))
        hair.addLine(to: CGPoint(x: herX - 8, y: h * 0.57))
        context.fill(hair, with: .color(Color(red: 0.30, green: 0.18, blue: 0.10)))

        // Kid right (Miles) — forest green
        let k2X = startX + w * 0.24
        var k2Body = Path()
        k2Body.move(to: CGPoint(x: k2X - 5, y: h * 0.74))
        k2Body.addLine(to: CGPoint(x: k2X - 3, y: h * 0.62))
        k2Body.addLine(to: CGPoint(x: k2X + 3, y: h * 0.62))
        k2Body.addLine(to: CGPoint(x: k2X + 5, y: h * 0.74))
        context.fill(k2Body, with: .color(Color(red: 0.18, green: 0.44, blue: 0.26)))
        var k2Head = Path()
        k2Head.addEllipse(in: CGRect(x: k2X - 5, y: h * 0.55, width: 10, height: 13))
        context.fill(k2Head, with: .color(Color(red: 0.90, green: 0.74, blue: 0.56)))

        // Dog — all black, .4 kid (40% the height of the right child)
        // Right kid (Miles) runs from head-top (h*0.55) to feet (h*0.74) = h*0.19 tall
        let kidHeight = h * 0.19
        let dogHeight = kidHeight * 0.40
        let dogWidth = dogHeight * 1.6
        let dogFeet = h * 0.74
        let dogX = k2X + 18                 // just to the right of Miles
        let dogColor = Color(red: 0.06, green: 0.05, blue: 0.04)

        // Body
        let bodyH = dogHeight * 0.42
        let bodyW = dogWidth * 0.70
        let bodyTop = dogFeet - dogHeight * 0.72
        var dogBody = Path()
        dogBody.addRoundedRect(
            in: CGRect(x: dogX - bodyW * 0.45, y: bodyTop, width: bodyW, height: bodyH),
            cornerSize: CGSize(width: bodyH * 0.4, height: bodyH * 0.4)
        )
        context.fill(dogBody, with: .color(dogColor))

        // Head
        let headW = dogHeight * 0.52
        let headH = dogHeight * 0.46
        var dogHead = Path()
        dogHead.addEllipse(in: CGRect(
            x: dogX + bodyW * 0.25 - headW * 0.2,
            y: bodyTop - headH * 0.55,
            width: headW, height: headH
        ))
        context.fill(dogHead, with: .color(dogColor))

        // Ears
        for earDX in [-0.10, 0.22] {
            var ear = Path()
            let ex = dogX + bodyW * 0.25 - headW * 0.2 + headW * (0.15 + earDX)
            let ey = bodyTop - headH * 0.55
            ear.move(to: CGPoint(x: ex, y: ey + 2))
            ear.addLine(to: CGPoint(x: ex + headW * 0.14, y: ey - headH * 0.35))
            ear.addLine(to: CGPoint(x: ex + headW * 0.28, y: ey + 2))
            ear.closeSubpath()
            context.fill(ear, with: .color(dogColor))
        }

        // Legs
        let legH = dogFeet - (bodyTop + bodyH)
        let legW = dogHeight * 0.10
        for lxOffset in [-0.35, -0.10, 0.15, 0.38] {
            var leg = Path()
            leg.addRect(CGRect(
                x: dogX + bodyW * lxOffset - legW / 2,
                y: bodyTop + bodyH - 1,
                width: legW, height: legH + 1
            ))
            context.fill(leg, with: .color(dogColor))
        }

        // Tail — curved up
        var tail = Path()
        let tailStart = CGPoint(x: dogX - bodyW * 0.45, y: bodyTop + bodyH * 0.2)
        tail.move(to: tailStart)
        tail.addQuadCurve(
            to: CGPoint(x: tailStart.x - dogHeight * 0.35, y: tailStart.y - dogHeight * 0.45),
            control: CGPoint(x: tailStart.x - dogHeight * 0.05, y: tailStart.y - dogHeight * 0.45)
        )
        context.stroke(tail, with: .color(dogColor), lineWidth: dogHeight * 0.09)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Warm golden light — sunny day
        var glow = Path()
        glow.addEllipse(in: CGRect(x: w * 0.20, y: h * 0.10, width: w * 0.60, height: h * 0.60))
        context.fill(glow, with: .color(Color(red: 1.0, green: 0.85, blue: 0.40).opacity(0.05)))

        var flare = Path()
        flare.addEllipse(in: CGRect(x: w * 0.75, y: h * 0.02, width: 25, height: 25))
        context.fill(flare, with: .color(Color(red: 1.0, green: 0.90, blue: 0.50).opacity(0.20)))
    }
}
