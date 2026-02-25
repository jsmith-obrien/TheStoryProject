import SwiftUI

// MARK: - Gazebo Scene (Node 5)
// Teal rain — Lake Ontario, proposal, wrong hand, rain on the pier
struct GazeboSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawLake(context: context, size: size)
            drawPier(context: context, size: size)
            drawGazebo(context: context, size: size)
            drawFigures(context: context, size: size)
            drawRain(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h * 0.50))
        context.fill(sky, with: .color(Color(red: 0.04, green: 0.08, blue: 0.14)))

        // Overcast cloud layers
        for i in 0..<4 {
            var cloud = Path()
            let cy = h * 0.05 + Double(i) * h * 0.10
            cloud.addEllipse(in: CGRect(x: w * Double(i) * 0.18, y: cy,
                                        width: w * 0.40, height: h * 0.08))
            context.fill(cloud, with: .color(Color(red: 0.10, green: 0.15, blue: 0.22).opacity(0.3)))
        }
    }

    func drawLake(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Lake Ontario
        var lake = Path()
        lake.addRect(CGRect(x: 0, y: h * 0.45, width: w, height: h * 0.25))
        context.fill(lake, with: .color(Color(red: 0.05, green: 0.10, blue: 0.18)))

        // Water reflections
        for i in 0..<8 {
            var ripple = Path()
            let ry = h * 0.48 + Double(i) * h * 0.03
            ripple.move(to: CGPoint(x: w * 0.05 + Double(i) * 12, y: ry))
            ripple.addLine(to: CGPoint(x: w * 0.05 + Double(i) * 12 + 40, y: ry))
            context.stroke(ripple, with: .color(Color(red: 0.20, green: 0.40, blue: 0.55).opacity(0.15)), lineWidth: 1)
        }
    }

    func drawPier(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Pier extending into lake
        var pier = Path()
        pier.move(to: CGPoint(x: w * 0.35, y: h * 0.70))
        pier.addLine(to: CGPoint(x: w * 0.30, y: h * 0.50))
        pier.addLine(to: CGPoint(x: w * 0.70, y: h * 0.50))
        pier.addLine(to: CGPoint(x: w * 0.65, y: h * 0.70))
        context.fill(pier, with: .color(Color(red: 0.14, green: 0.12, blue: 0.10)))

        // Pier planks
        for i in 0..<6 {
            var plank = Path()
            let py = h * 0.52 + Double(i) * h * 0.03
            let inset = Double(i) * 2
            plank.move(to: CGPoint(x: w * 0.31 + inset, y: py))
            plank.addLine(to: CGPoint(x: w * 0.69 - inset, y: py))
            context.stroke(plank, with: .color(Color(red: 0.18, green: 0.15, blue: 0.12).opacity(0.5)), lineWidth: 0.5)
        }

        // Shore / ground
        var shore = Path()
        shore.addRect(CGRect(x: 0, y: h * 0.70, width: w, height: h * 0.30))
        context.fill(shore, with: .color(Color(red: 0.06, green: 0.08, blue: 0.12)))

        // Railing posts
        for px in [w * 0.32, w * 0.42, w * 0.52, w * 0.62] {
            var post = Path()
            let postY = h * 0.50 + (px - w * 0.30) / (w * 0.40) * h * 0.20
            post.move(to: CGPoint(x: px, y: postY))
            post.addLine(to: CGPoint(x: px, y: postY - h * 0.12))
            context.stroke(post, with: .color(Color(red: 0.18, green: 0.16, blue: 0.14).opacity(0.6)), lineWidth: 2)
        }
    }

    func drawGazebo(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Gazebo structure at end of pier
        let gx = w * 0.50; let gy = h * 0.50

        // Roof
        var roof = Path()
        roof.move(to: CGPoint(x: gx - w * 0.12, y: gy - h * 0.06))
        roof.addLine(to: CGPoint(x: gx, y: gy - h * 0.18))
        roof.addLine(to: CGPoint(x: gx + w * 0.12, y: gy - h * 0.06))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.12, green: 0.15, blue: 0.20)))

        // Posts
        var postL = Path()
        postL.move(to: CGPoint(x: gx - w * 0.10, y: gy - h * 0.05))
        postL.addLine(to: CGPoint(x: gx - w * 0.10, y: gy + h * 0.08))
        context.stroke(postL, with: .color(Color(red: 0.18, green: 0.20, blue: 0.26)), lineWidth: 2.5)

        var postR = Path()
        postR.move(to: CGPoint(x: gx + w * 0.10, y: gy - h * 0.05))
        postR.addLine(to: CGPoint(x: gx + w * 0.10, y: gy + h * 0.08))
        context.stroke(postR, with: .color(Color(red: 0.18, green: 0.20, blue: 0.26)), lineWidth: 2.5)
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures in the gazebo — him on one knee, her standing
        let himX = w * 0.47
        let herX = w * 0.54

        // Him — kneeling
        var himKnee = Path()
        himKnee.move(to: CGPoint(x: himX - 4, y: h * 0.56))
        himKnee.addLine(to: CGPoint(x: himX - 8, y: h * 0.52))
        himKnee.addLine(to: CGPoint(x: himX + 4, y: h * 0.50))
        context.stroke(himKnee, with: .color(Color(red: 0.18, green: 0.22, blue: 0.30)), lineWidth: 4)

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 6, y: h * 0.50))
        himTorso.addLine(to: CGPoint(x: himX - 4, y: h * 0.40))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.40))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.50))
        context.fill(himTorso, with: .color(Color(red: 0.20, green: 0.25, blue: 0.34)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.32, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.60, green: 0.46, blue: 0.34)))

        // Arm extended — offering ring (wrong hand)
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX + 5, y: h * 0.43))
        himArm.addQuadCurve(to: CGPoint(x: herX - 4, y: h * 0.44),
                            control: CGPoint(x: (himX + herX) / 2, y: h * 0.40))
        context.stroke(himArm, with: .color(Color(red: 0.48, green: 0.36, blue: 0.26)), lineWidth: 2.5)

        // Ring glint
        var ring = Path()
        ring.addEllipse(in: CGRect(x: herX - 5, y: h * 0.43, width: 3, height: 3))
        context.fill(ring, with: .color(Color(red: 0.80, green: 0.90, blue: 1.0).opacity(0.8)))

        // Her — standing, hand to mouth
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 5, y: h * 0.56))
        herLegs.addLine(to: CGPoint(x: herX - 2, y: h * 0.44))
        herLegs.addLine(to: CGPoint(x: herX + 4, y: h * 0.44))
        herLegs.addLine(to: CGPoint(x: herX + 7, y: h * 0.56))
        context.fill(herLegs, with: .color(Color(red: 0.22, green: 0.18, blue: 0.14)))

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 7, y: h * 0.44))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.30))
        herTorso.addLine(to: CGPoint(x: herX + 6, y: h * 0.30))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.44))
        context.fill(herTorso, with: .color(Color(red: 0.35, green: 0.28, blue: 0.40)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 6, y: h * 0.22, width: 12, height: 15))
        context.fill(herHead, with: .color(Color(red: 0.72, green: 0.56, blue: 0.40)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 6, y: h * 0.27))
        hair.addQuadCurve(to: CGPoint(x: herX + 6, y: h * 0.27),
                          control: CGPoint(x: herX, y: h * 0.19))
        hair.addLine(to: CGPoint(x: herX + 8, y: h * 0.32))
        hair.addLine(to: CGPoint(x: herX - 8, y: h * 0.32))
        context.fill(hair, with: .color(Color(red: 0.30, green: 0.18, blue: 0.10)))

        // Her hand to mouth
        var herArm = Path()
        herArm.move(to: CGPoint(x: herX + 5, y: h * 0.34))
        herArm.addQuadCurve(to: CGPoint(x: herX + 2, y: h * 0.24),
                            control: CGPoint(x: herX + 8, y: h * 0.28))
        context.stroke(herArm, with: .color(Color(red: 0.58, green: 0.44, blue: 0.32)), lineWidth: 2)
    }

    func drawRain(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var ctx = context
        ctx.opacity = 0.20

        // Rain streaks
        for i in 0..<30 {
            var drop = Path()
            let dx = Double(i) * w / 30.0 + Double(i % 3) * 4.0
            let dy = Double(i % 5) * h * 0.12
            drop.move(to: CGPoint(x: dx, y: dy))
            drop.addLine(to: CGPoint(x: dx - 2, y: dy + h * 0.06))
            ctx.stroke(drop, with: .color(Color(red: 0.40, green: 0.60, blue: 0.80).opacity(0.25)), lineWidth: 0.8)
        }
    }
}
