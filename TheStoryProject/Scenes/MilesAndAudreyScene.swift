import SwiftUI

// MARK: - Miles and Audrey Scene (Node 9)
// Warm amber — watching her become a mom, family
struct MilesAndAudreySceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawRoom(context: context, size: size)
            drawHerAndKids(context: context, size: size)
            drawHimInDoorway(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.10, green: 0.07, blue: 0.03)))
    }

    func drawRoom(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Floor
        var floor = Path()
        floor.addRect(CGRect(x: 0, y: h * 0.75, width: w, height: h * 0.25))
        context.fill(floor, with: .color(Color(red: 0.12, green: 0.08, blue: 0.04)))

        // Rug
        var rug = Path()
        rug.addRoundedRect(in: CGRect(x: w * 0.25, y: h * 0.76, width: w * 0.40, height: h * 0.14),
                           cornerSize: CGSize(width: 4, height: 4))
        context.fill(rug, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

        // Doorframe on left
        var doorL = Path()
        doorL.addRect(CGRect(x: w * 0.08, y: h * 0.10, width: w * 0.03, height: h * 0.78))
        context.fill(doorL, with: .color(Color(red: 0.16, green: 0.11, blue: 0.06)))

        var doorR = Path()
        doorR.addRect(CGRect(x: w * 0.20, y: h * 0.10, width: w * 0.03, height: h * 0.78))
        context.fill(doorR, with: .color(Color(red: 0.16, green: 0.11, blue: 0.06)))

        var doorTop = Path()
        doorTop.addRect(CGRect(x: w * 0.08, y: h * 0.10, width: w * 0.15, height: h * 0.03))
        context.fill(doorTop, with: .color(Color(red: 0.16, green: 0.11, blue: 0.06)))
    }

    func drawHerAndKids(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Her — kneeling/crouching, at kid level
        let herX = w * 0.45

        // Kneeling body
        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 8, y: h * 0.70))
        herTorso.addLine(to: CGPoint(x: herX - 6, y: h * 0.54))
        herTorso.addLine(to: CGPoint(x: herX + 6, y: h * 0.54))
        herTorso.addLine(to: CGPoint(x: herX + 8, y: h * 0.70))
        context.fill(herTorso, with: .color(Color(red: 0.42, green: 0.24, blue: 0.14)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 7, y: h * 0.45, width: 14, height: 16))
        context.fill(herHead, with: .color(Color(red: 0.78, green: 0.60, blue: 0.44)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 7, y: h * 0.50))
        hair.addQuadCurve(to: CGPoint(x: herX + 7, y: h * 0.50),
                          control: CGPoint(x: herX, y: h * 0.42))
        hair.addLine(to: CGPoint(x: herX + 9, y: h * 0.55))
        hair.addLine(to: CGPoint(x: herX - 9, y: h * 0.55))
        context.fill(hair, with: .color(Color(red: 0.32, green: 0.20, blue: 0.10)))

        // Her arm — reaching toward child
        var herArm = Path()
        herArm.move(to: CGPoint(x: herX + 5, y: h * 0.58))
        herArm.addQuadCurve(to: CGPoint(x: herX + 18, y: h * 0.56),
                            control: CGPoint(x: herX + 12, y: h * 0.54))
        context.stroke(herArm, with: .color(Color(red: 0.62, green: 0.46, blue: 0.32)), lineWidth: 2.5)

        // Child 1 (smaller, closer — Audrey-ish)
        let kid1X = w * 0.56

        var kid1Body = Path()
        kid1Body.move(to: CGPoint(x: kid1X - 4, y: h * 0.74))
        kid1Body.addLine(to: CGPoint(x: kid1X - 3, y: h * 0.62))
        kid1Body.addLine(to: CGPoint(x: kid1X + 3, y: h * 0.62))
        kid1Body.addLine(to: CGPoint(x: kid1X + 4, y: h * 0.74))
        context.fill(kid1Body, with: .color(Color(red: 0.50, green: 0.30, blue: 0.20)))

        var kid1Head = Path()
        kid1Head.addEllipse(in: CGRect(x: kid1X - 5, y: h * 0.55, width: 10, height: 12))
        context.fill(kid1Head, with: .color(Color(red: 0.75, green: 0.58, blue: 0.42)))

        // Child 2 (taller, beside — Miles-ish)
        let kid2X = w * 0.64

        var kid2Body = Path()
        kid2Body.move(to: CGPoint(x: kid2X - 5, y: h * 0.74))
        kid2Body.addLine(to: CGPoint(x: kid2X - 3, y: h * 0.58))
        kid2Body.addLine(to: CGPoint(x: kid2X + 3, y: h * 0.58))
        kid2Body.addLine(to: CGPoint(x: kid2X + 5, y: h * 0.74))
        context.fill(kid2Body, with: .color(Color(red: 0.26, green: 0.18, blue: 0.12)))

        var kid2Head = Path()
        kid2Head.addEllipse(in: CGRect(x: kid2X - 5, y: h * 0.50, width: 10, height: 14))
        context.fill(kid2Head, with: .color(Color(red: 0.70, green: 0.54, blue: 0.38)))
    }

    func drawHimInDoorway(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Him — leaning in doorway, watching
        let himX = w * 0.14

        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 5, y: h * 0.88))
        himLegs.addLine(to: CGPoint(x: himX - 2, y: h * 0.68))
        himLegs.addLine(to: CGPoint(x: himX + 4, y: h * 0.68))
        himLegs.addLine(to: CGPoint(x: himX + 7, y: h * 0.88))
        context.fill(himLegs, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 7, y: h * 0.68))
        himTorso.addLine(to: CGPoint(x: himX - 5, y: h * 0.48))
        himTorso.addLine(to: CGPoint(x: himX + 7, y: h * 0.48))
        himTorso.addLine(to: CGPoint(x: himX + 9, y: h * 0.68))
        context.fill(himTorso, with: .color(Color(red: 0.22, green: 0.16, blue: 0.08)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 7, y: h * 0.40, width: 14, height: 16))
        context.fill(himHead, with: .color(Color(red: 0.65, green: 0.50, blue: 0.36)))

        // Leaning arm on doorframe
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX + 6, y: h * 0.52))
        himArm.addLine(to: CGPoint(x: w * 0.20, y: h * 0.44))
        context.stroke(himArm, with: .color(Color(red: 0.50, green: 0.38, blue: 0.26)), lineWidth: 2.5)
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Warm light on the scene — focused on her and kids
        var glow = Path()
        glow.addEllipse(in: CGRect(x: w * 0.30, y: h * 0.35, width: w * 0.45, height: h * 0.50))
        context.fill(glow, with: .color(Color(red: 1.0, green: 0.75, blue: 0.35).opacity(0.06)))

        // Doorway slightly darker — him watching from shadow
        var shadow = Path()
        shadow.addRect(CGRect(x: w * 0.08, y: h * 0.13, width: w * 0.15, height: h * 0.75))
        context.fill(shadow, with: .color(Color(red: 0.04, green: 0.03, blue: 0.02).opacity(0.3)))
    }
}
