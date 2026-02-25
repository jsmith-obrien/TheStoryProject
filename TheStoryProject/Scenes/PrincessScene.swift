import SwiftUI

// MARK: - Princess Scene (Node 6)
// Golden — wedding photos in a park, child calls her a princess
struct PrincessSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawTrees(context: context, size: size)
            drawGround(context: context, size: size)
            drawFigures(context: context, size: size)
            drawChild(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(sky, with: .color(Color(red: 0.12, green: 0.08, blue: 0.02)))

        // Golden hour light
        var sunGlow = Path()
        sunGlow.addEllipse(in: CGRect(x: w * 0.60, y: -h * 0.10, width: w * 0.50, height: h * 0.40))
        context.fill(sunGlow, with: .color(Color(red: 1.0, green: 0.80, blue: 0.30).opacity(0.12)))
    }

    func drawTrees(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Park trees — impressionistic canopy shapes
        let trees: [(Double, Double, Double, Double)] = [
            (0.08, 0.15, 100, 90),
            (0.18, 0.20, 80, 70),
            (0.82, 0.18, 90, 80),
            (0.92, 0.22, 70, 65),
        ]
        for (tx, ty, tw, th) in trees {
            // Trunk
            var trunk = Path()
            trunk.addRect(CGRect(x: w * tx - 4, y: h * ty + th * 0.5, width: 8, height: h * 0.40))
            context.fill(trunk, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

            // Canopy
            var canopy = Path()
            canopy.addEllipse(in: CGRect(x: w * tx - tw / 2, y: h * ty, width: tw, height: th))
            context.fill(canopy, with: .color(Color(red: 0.15, green: 0.20, blue: 0.08).opacity(0.6)))
        }
    }

    func drawGround(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Park grass
        var grass = Path()
        grass.addRect(CGRect(x: 0, y: h * 0.68, width: w, height: h * 0.32))
        context.fill(grass, with: .color(Color(red: 0.10, green: 0.12, blue: 0.05)))

        // Path
        var walkway = Path()
        walkway.move(to: CGPoint(x: 0, y: h * 0.78))
        walkway.addQuadCurve(to: CGPoint(x: w, y: h * 0.80),
                             control: CGPoint(x: w * 0.50, y: h * 0.74))
        walkway.addLine(to: CGPoint(x: w, y: h * 0.84))
        walkway.addQuadCurve(to: CGPoint(x: 0, y: h * 0.82),
                             control: CGPoint(x: w * 0.50, y: h * 0.78))
        context.fill(walkway, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Her in wedding gown — center, luminous
        let herX = w * 0.48

        // Gown — wider, flowing
        var gown = Path()
        gown.move(to: CGPoint(x: herX - 20, y: h * 0.72))
        gown.addQuadCurve(to: CGPoint(x: herX, y: h * 0.46),
                          control: CGPoint(x: herX - 14, y: h * 0.58))
        gown.addQuadCurve(to: CGPoint(x: herX + 20, y: h * 0.72),
                          control: CGPoint(x: herX + 14, y: h * 0.58))
        context.fill(gown, with: .color(Color(red: 0.92, green: 0.88, blue: 0.80).opacity(0.7)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 7, y: h * 0.36, width: 14, height: 17))
        context.fill(herHead, with: .color(Color(red: 0.82, green: 0.65, blue: 0.48)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 7, y: h * 0.41))
        hair.addQuadCurve(to: CGPoint(x: herX + 7, y: h * 0.41),
                          control: CGPoint(x: herX, y: h * 0.33))
        hair.addLine(to: CGPoint(x: herX + 9, y: h * 0.46))
        hair.addLine(to: CGPoint(x: herX - 9, y: h * 0.46))
        context.fill(hair, with: .color(Color(red: 0.35, green: 0.22, blue: 0.12)))

        // Veil hint
        var veil = Path()
        veil.move(to: CGPoint(x: herX + 5, y: h * 0.38))
        veil.addQuadCurve(to: CGPoint(x: herX + 18, y: h * 0.52),
                          control: CGPoint(x: herX + 16, y: h * 0.40))
        context.stroke(veil, with: .color(Color.white.opacity(0.15)), lineWidth: 6)

        // Him beside her
        let himX = w * 0.38

        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 6, y: h * 0.72))
        himLegs.addLine(to: CGPoint(x: himX - 2, y: h * 0.56))
        himLegs.addLine(to: CGPoint(x: himX + 4, y: h * 0.56))
        himLegs.addLine(to: CGPoint(x: himX + 8, y: h * 0.72))
        context.fill(himLegs, with: .color(Color(red: 0.12, green: 0.10, blue: 0.08)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 8, y: h * 0.56))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.40))
        himTorso.addLine(to: CGPoint(x: himX + 7, y: h * 0.40))
        himTorso.addLine(to: CGPoint(x: himX + 9, y: h * 0.56))
        context.fill(himTorso, with: .color(Color(red: 0.14, green: 0.12, blue: 0.10)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.32, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.68, green: 0.52, blue: 0.38)))
    }

    func drawChild(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Small child in foreground right — pointing
        let cx = w * 0.72

        // Small body
        var childBody = Path()
        childBody.move(to: CGPoint(x: cx - 4, y: h * 0.80))
        childBody.addLine(to: CGPoint(x: cx - 3, y: h * 0.72))
        childBody.addLine(to: CGPoint(x: cx + 3, y: h * 0.72))
        childBody.addLine(to: CGPoint(x: cx + 4, y: h * 0.80))
        context.fill(childBody, with: .color(Color(red: 0.30, green: 0.22, blue: 0.12)))

        var childHead = Path()
        childHead.addEllipse(in: CGRect(x: cx - 5, y: h * 0.66, width: 10, height: 11))
        context.fill(childHead, with: .color(Color(red: 0.72, green: 0.55, blue: 0.40)))

        // Pointing arm
        var arm = Path()
        arm.move(to: CGPoint(x: cx - 3, y: h * 0.74))
        arm.addLine(to: CGPoint(x: cx - 16, y: h * 0.68))
        context.stroke(arm, with: .color(Color(red: 0.55, green: 0.42, blue: 0.30)), lineWidth: 2)

        // Father silhouette behind child
        let fx = w * 0.76

        var fatherLegs = Path()
        fatherLegs.move(to: CGPoint(x: fx - 5, y: h * 0.80))
        fatherLegs.addLine(to: CGPoint(x: fx - 2, y: h * 0.66))
        fatherLegs.addLine(to: CGPoint(x: fx + 3, y: h * 0.66))
        fatherLegs.addLine(to: CGPoint(x: fx + 6, y: h * 0.80))
        context.fill(fatherLegs, with: .color(Color(red: 0.12, green: 0.10, blue: 0.06)))

        var fatherTorso = Path()
        fatherTorso.move(to: CGPoint(x: fx - 7, y: h * 0.66))
        fatherTorso.addLine(to: CGPoint(x: fx - 5, y: h * 0.52))
        fatherTorso.addLine(to: CGPoint(x: fx + 5, y: h * 0.52))
        fatherTorso.addLine(to: CGPoint(x: fx + 7, y: h * 0.66))
        context.fill(fatherTorso, with: .color(Color(red: 0.14, green: 0.12, blue: 0.08)))

        var fatherHead = Path()
        fatherHead.addEllipse(in: CGRect(x: fx - 6, y: h * 0.44, width: 12, height: 14))
        context.fill(fatherHead, with: .color(Color(red: 0.55, green: 0.42, blue: 0.30)))
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Golden glow around her
        var brideGlow = Path()
        brideGlow.addEllipse(in: CGRect(x: w * 0.35, y: h * 0.30, width: w * 0.30, height: h * 0.50))
        context.fill(brideGlow, with: .color(Color(red: 1.0, green: 0.85, blue: 0.40).opacity(0.08)))

        // Lens flare / golden hour
        var flare = Path()
        flare.addEllipse(in: CGRect(x: w * 0.75, y: h * 0.02, width: 30, height: 30))
        context.fill(flare, with: .color(Color(red: 1.0, green: 0.90, blue: 0.50).opacity(0.25)))
    }
}
