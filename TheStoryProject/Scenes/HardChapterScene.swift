import SwiftUI

// MARK: - Hard Chapter Scene (Node 8)
// Deep violet — infertility, quiet, minimal, Six Feet Under energy
struct HardChapterSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawRoom(context: context, size: size)
            drawFigures(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.05, green: 0.04, blue: 0.07)))
    }

    func drawRoom(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Minimal room — just enough to suggest interior
        // Floor
        var floor = Path()
        floor.addRect(CGRect(x: w * 0.10, y: h * 0.72, width: w * 0.80, height: h * 0.28))
        context.fill(floor, with: .color(Color(red: 0.07, green: 0.06, blue: 0.09)))

        // Wall line
        var wallLine = Path()
        wallLine.move(to: CGPoint(x: w * 0.10, y: h * 0.72))
        wallLine.addLine(to: CGPoint(x: w * 0.90, y: h * 0.72))
        context.stroke(wallLine, with: .color(Color(red: 0.14, green: 0.12, blue: 0.18).opacity(0.3)), lineWidth: 0.5)

        // Window — pale, overexposed daylight outside
        var window = Path()
        window.addRoundedRect(in: CGRect(x: w * 0.62, y: h * 0.18, width: w * 0.20, height: h * 0.35),
                               cornerSize: CGSize(width: 2, height: 2))
        context.fill(window, with: .color(Color(red: 0.20, green: 0.18, blue: 0.25).opacity(0.15)))
        context.stroke(window, with: .color(Color(red: 0.14, green: 0.12, blue: 0.18).opacity(0.3)), lineWidth: 1)

        // Curtain suggestion
        var curtainL = Path()
        curtainL.move(to: CGPoint(x: w * 0.62, y: h * 0.18))
        curtainL.addQuadCurve(to: CGPoint(x: w * 0.62, y: h * 0.53),
                              control: CGPoint(x: w * 0.58, y: h * 0.35))
        context.stroke(curtainL, with: .color(Color(red: 0.15, green: 0.12, blue: 0.20).opacity(0.3)), lineWidth: 2)

        var curtainR = Path()
        curtainR.move(to: CGPoint(x: w * 0.82, y: h * 0.18))
        curtainR.addQuadCurve(to: CGPoint(x: w * 0.82, y: h * 0.53),
                              control: CGPoint(x: w * 0.86, y: h * 0.35))
        context.stroke(curtainR, with: .color(Color(red: 0.15, green: 0.12, blue: 0.20).opacity(0.3)), lineWidth: 2)
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures sitting on a bed/edge — not touching, close but separate
        // The isolation of shared grief

        // Bed edge suggestion
        var bed = Path()
        bed.addRoundedRect(in: CGRect(x: w * 0.22, y: h * 0.62, width: w * 0.36, height: h * 0.06),
                           cornerSize: CGSize(width: 3, height: 3))
        context.fill(bed, with: .color(Color(red: 0.10, green: 0.08, blue: 0.12)))

        // Him — sitting, head slightly bowed
        let himX = w * 0.33

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 9, y: h * 0.62))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.44))
        himTorso.addLine(to: CGPoint(x: himX + 6, y: h * 0.43))
        himTorso.addLine(to: CGPoint(x: himX + 9, y: h * 0.62))
        context.fill(himTorso, with: .color(Color(red: 0.12, green: 0.10, blue: 0.16)))

        var himHead = Path()
        // Head slightly tilted down
        himHead.addEllipse(in: CGRect(x: himX - 8, y: h * 0.36, width: 16, height: 17))
        context.fill(himHead, with: .color(Color(red: 0.55, green: 0.42, blue: 0.32)))

        // Legs
        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 6, y: h * 0.62))
        himLegs.addLine(to: CGPoint(x: himX - 8, y: h * 0.78))
        context.stroke(himLegs, with: .color(Color(red: 0.10, green: 0.08, blue: 0.12)), lineWidth: 5)
        var himLeg2 = Path()
        himLeg2.move(to: CGPoint(x: himX + 4, y: h * 0.62))
        himLeg2.addLine(to: CGPoint(x: himX + 2, y: h * 0.78))
        context.stroke(himLeg2, with: .color(Color(red: 0.10, green: 0.08, blue: 0.12)), lineWidth: 5)

        // Arms on knees
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX - 6, y: h * 0.48))
        himArm.addQuadCurve(to: CGPoint(x: himX - 4, y: h * 0.62),
                            control: CGPoint(x: himX - 12, y: h * 0.56))
        context.stroke(himArm, with: .color(Color(red: 0.42, green: 0.32, blue: 0.24)), lineWidth: 2.5)

        // Her — sitting, slightly apart, hands in lap
        let herX = w * 0.48

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 7, y: h * 0.62))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.45))
        herTorso.addLine(to: CGPoint(x: herX + 6, y: h * 0.45))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.62))
        context.fill(herTorso, with: .color(Color(red: 0.18, green: 0.14, blue: 0.22)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 7, y: h * 0.37, width: 14, height: 16))
        context.fill(herHead, with: .color(Color(red: 0.62, green: 0.48, blue: 0.36)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 7, y: h * 0.42))
        hair.addQuadCurve(to: CGPoint(x: herX + 7, y: h * 0.42),
                          control: CGPoint(x: herX, y: h * 0.34))
        hair.addLine(to: CGPoint(x: herX + 9, y: h * 0.47))
        hair.addLine(to: CGPoint(x: herX - 9, y: h * 0.47))
        context.fill(hair, with: .color(Color(red: 0.28, green: 0.18, blue: 0.10)))

        // Legs
        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 4, y: h * 0.62))
        herLegs.addLine(to: CGPoint(x: herX - 6, y: h * 0.78))
        context.stroke(herLegs, with: .color(Color(red: 0.14, green: 0.10, blue: 0.16)), lineWidth: 4)
        var herLeg2 = Path()
        herLeg2.move(to: CGPoint(x: herX + 4, y: h * 0.62))
        herLeg2.addLine(to: CGPoint(x: herX + 2, y: h * 0.78))
        context.stroke(herLeg2, with: .color(Color(red: 0.14, green: 0.10, blue: 0.16)), lineWidth: 4)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Very faint light from window falling between them
        var windowLight = Path()
        windowLight.move(to: CGPoint(x: w * 0.65, y: h * 0.53))
        windowLight.addLine(to: CGPoint(x: w * 0.35, y: h * 0.72))
        windowLight.addLine(to: CGPoint(x: w * 0.55, y: h * 0.72))
        windowLight.addLine(to: CGPoint(x: w * 0.80, y: h * 0.53))
        context.fill(windowLight, with: .color(Color(red: 0.50, green: 0.45, blue: 0.60).opacity(0.03)))

        // The gap between them — the light falls in the space
        var gapLight = Path()
        gapLight.addRect(CGRect(x: w * 0.39, y: h * 0.42, width: w * 0.04, height: h * 0.30))
        context.fill(gapLight, with: .color(Color(red: 0.55, green: 0.48, blue: 0.65).opacity(0.02)))
    }
}
