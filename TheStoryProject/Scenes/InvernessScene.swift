import SwiftUI

// MARK: - Inverness Scene (Node 11)
// Highland mist — Inverness Castle, River Ness, moody sky, four figures walking
struct InvernessSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawHills(context: context, size: size)
            drawCastle(context: context, size: size)
            drawRiver(context: context, size: size)
            drawBank(context: context, size: size)
            drawFigures(context: context, size: size)
            drawMist(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(sky, with: .color(Color(red: 0.06, green: 0.08, blue: 0.07)))

        // Moody cloud layers — grey, soft
        for (cx, cy, cw, ch) in [(0.0, 0.02, 0.50, 0.10), (0.30, 0.05, 0.45, 0.08),
                                   (0.55, 0.01, 0.40, 0.09), (0.10, 0.08, 0.35, 0.07)] {
            var cloud = Path()
            cloud.addEllipse(in: CGRect(x: w * cx, y: h * cy, width: w * cw, height: h * ch))
            context.fill(cloud, with: .color(Color(red: 0.12, green: 0.14, blue: 0.12).opacity(0.4)))
        }
    }

    func drawHills(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Distant Highland hills
        var hills = Path()
        hills.move(to: CGPoint(x: 0, y: h * 0.28))
        hills.addQuadCurve(to: CGPoint(x: w * 0.25, y: h * 0.22),
                           control: CGPoint(x: w * 0.12, y: h * 0.18))
        hills.addQuadCurve(to: CGPoint(x: w * 0.50, y: h * 0.26),
                           control: CGPoint(x: w * 0.38, y: h * 0.30))
        hills.addQuadCurve(to: CGPoint(x: w * 0.75, y: h * 0.20),
                           control: CGPoint(x: w * 0.62, y: h * 0.16))
        hills.addQuadCurve(to: CGPoint(x: w, y: h * 0.25),
                           control: CGPoint(x: w * 0.88, y: h * 0.28))
        hills.addLine(to: CGPoint(x: w, y: h * 0.40))
        hills.addLine(to: CGPoint(x: 0, y: h * 0.40))
        context.fill(hills, with: .color(Color(red: 0.10, green: 0.16, blue: 0.10)))
    }

    func drawCastle(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Inverness Castle — on the hill, recognizable silhouette
        let cx = w * 0.62

        // Hill the castle sits on
        var hill = Path()
        hill.addEllipse(in: CGRect(x: cx - w * 0.15, y: h * 0.22, width: w * 0.30, height: h * 0.16))
        context.fill(hill, with: .color(Color(red: 0.12, green: 0.18, blue: 0.11)))

        // Castle body
        var castle = Path()
        castle.addRect(CGRect(x: cx - 22, y: h * 0.16, width: 44, height: h * 0.14))
        context.fill(castle, with: .color(Color(red: 0.20, green: 0.16, blue: 0.12)))

        // Towers
        for tx in [cx - 22.0, cx + 18.0] {
            var tower = Path()
            tower.addRect(CGRect(x: tx, y: h * 0.10, width: 10, height: h * 0.20))
            context.fill(tower, with: .color(Color(red: 0.22, green: 0.18, blue: 0.13)))
            // Battlements
            var bat = Path()
            bat.addRect(CGRect(x: tx - 1, y: h * 0.10, width: 12, height: 4))
            context.fill(bat, with: .color(Color(red: 0.24, green: 0.20, blue: 0.14)))
        }

        // Central spire
        var spire = Path()
        spire.move(to: CGPoint(x: cx - 3, y: h * 0.16))
        spire.addLine(to: CGPoint(x: cx, y: h * 0.08))
        spire.addLine(to: CGPoint(x: cx + 3, y: h * 0.16))
        context.fill(spire, with: .color(Color(red: 0.22, green: 0.18, blue: 0.13)))

        // Windows — tiny warm lights
        for (wx, wy) in [(cx - 12.0, h * 0.20), (cx + 4.0, h * 0.20), (cx - 5.0, h * 0.24)] {
            var win = Path()
            win.addRect(CGRect(x: wx, y: wy, width: 4, height: 5))
            context.fill(win, with: .color(Color(red: 0.85, green: 0.70, blue: 0.35).opacity(0.30)))
        }
    }

    func drawRiver(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // River Ness — flowing through the scene
        var river = Path()
        river.move(to: CGPoint(x: 0, y: h * 0.48))
        river.addQuadCurve(to: CGPoint(x: w * 0.50, y: h * 0.50),
                           control: CGPoint(x: w * 0.25, y: h * 0.44))
        river.addQuadCurve(to: CGPoint(x: w, y: h * 0.46),
                           control: CGPoint(x: w * 0.75, y: h * 0.52))
        river.addLine(to: CGPoint(x: w, y: h * 0.58))
        river.addQuadCurve(to: CGPoint(x: w * 0.50, y: h * 0.60),
                           control: CGPoint(x: w * 0.75, y: h * 0.62))
        river.addQuadCurve(to: CGPoint(x: 0, y: h * 0.58),
                           control: CGPoint(x: w * 0.25, y: h * 0.56))
        context.fill(river, with: .color(Color(red: 0.06, green: 0.12, blue: 0.14)))

        // Reflections
        for i in 0..<6 {
            var ref = Path()
            let ry = h * 0.50 + Double(i) * h * 0.015
            ref.move(to: CGPoint(x: w * 0.10 + Double(i) * 25, y: ry))
            ref.addLine(to: CGPoint(x: w * 0.10 + Double(i) * 25 + 30, y: ry))
            context.stroke(ref, with: .color(Color(red: 0.25, green: 0.40, blue: 0.35).opacity(0.12)), lineWidth: 1)
        }

        // Castle reflection in water
        var castleRef = Path()
        castleRef.addRect(CGRect(x: w * 0.58, y: h * 0.50, width: 20, height: h * 0.06))
        context.fill(castleRef, with: .color(Color(red: 0.18, green: 0.14, blue: 0.10).opacity(0.10)))
    }

    func drawBank(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Riverbank where the family walks
        var bank = Path()
        bank.move(to: CGPoint(x: 0, y: h * 0.58))
        bank.addQuadCurve(to: CGPoint(x: w, y: h * 0.58),
                          control: CGPoint(x: w * 0.50, y: h * 0.60))
        bank.addLine(to: CGPoint(x: w, y: h))
        bank.addLine(to: CGPoint(x: 0, y: h))
        context.fill(bank, with: .color(Color(red: 0.08, green: 0.12, blue: 0.08)))

        // Path along the river
        var walkPath = Path()
        walkPath.move(to: CGPoint(x: 0, y: h * 0.72))
        walkPath.addQuadCurve(to: CGPoint(x: w, y: h * 0.74),
                              control: CGPoint(x: w * 0.50, y: h * 0.70))
        walkPath.addLine(to: CGPoint(x: w, y: h * 0.78))
        walkPath.addQuadCurve(to: CGPoint(x: 0, y: h * 0.76),
                              control: CGPoint(x: w * 0.50, y: h * 0.74))
        context.fill(walkPath, with: .color(Color(red: 0.12, green: 0.10, blue: 0.08)))
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Four figures walking along the river — two tall, two small
        let baseY = h * 0.72

        // Kid 1 (smaller — Audrey)
        let k1X = w * 0.34
        var k1Body = Path()
        k1Body.move(to: CGPoint(x: k1X - 4, y: baseY))
        k1Body.addLine(to: CGPoint(x: k1X - 3, y: baseY - h * 0.08))
        k1Body.addLine(to: CGPoint(x: k1X + 3, y: baseY - h * 0.08))
        k1Body.addLine(to: CGPoint(x: k1X + 4, y: baseY))
        context.fill(k1Body, with: .color(Color(red: 0.35, green: 0.22, blue: 0.15)))
        var k1Head = Path()
        k1Head.addEllipse(in: CGRect(x: k1X - 4, y: baseY - h * 0.12, width: 8, height: 9))
        context.fill(k1Head, with: .color(Color(red: 0.72, green: 0.56, blue: 0.40)))

        // Him
        let himX = w * 0.42
        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 7, y: baseY))
        himTorso.addLine(to: CGPoint(x: himX - 5, y: baseY - h * 0.16))
        himTorso.addLine(to: CGPoint(x: himX + 5, y: baseY - h * 0.16))
        himTorso.addLine(to: CGPoint(x: himX + 7, y: baseY))
        context.fill(himTorso, with: .color(Color(red: 0.20, green: 0.22, blue: 0.18)))
        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 6, y: baseY - h * 0.22, width: 12, height: 14))
        context.fill(himHead, with: .color(Color(red: 0.65, green: 0.50, blue: 0.36)))

        // Her
        let herX = w * 0.52
        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 6, y: baseY))
        herTorso.addLine(to: CGPoint(x: herX - 4, y: baseY - h * 0.15))
        herTorso.addLine(to: CGPoint(x: herX + 5, y: baseY - h * 0.15))
        herTorso.addLine(to: CGPoint(x: herX + 7, y: baseY))
        context.fill(herTorso, with: .color(Color(red: 0.38, green: 0.25, blue: 0.18)))
        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 5, y: baseY - h * 0.21, width: 11, height: 13))
        context.fill(herHead, with: .color(Color(red: 0.75, green: 0.58, blue: 0.42)))
        var hair = Path()
        hair.move(to: CGPoint(x: herX - 5, y: baseY - h * 0.18))
        hair.addQuadCurve(to: CGPoint(x: herX + 6, y: baseY - h * 0.18),
                          control: CGPoint(x: herX, y: baseY - h * 0.24))
        hair.addLine(to: CGPoint(x: herX + 7, y: baseY - h * 0.15))
        hair.addLine(to: CGPoint(x: herX - 7, y: baseY - h * 0.15))
        context.fill(hair, with: .color(Color(red: 0.32, green: 0.20, blue: 0.10)))

        // Kid 2 (taller — Miles)
        let k2X = w * 0.60
        var k2Body = Path()
        k2Body.move(to: CGPoint(x: k2X - 4, y: baseY))
        k2Body.addLine(to: CGPoint(x: k2X - 3, y: baseY - h * 0.10))
        k2Body.addLine(to: CGPoint(x: k2X + 3, y: baseY - h * 0.10))
        k2Body.addLine(to: CGPoint(x: k2X + 4, y: baseY))
        context.fill(k2Body, with: .color(Color(red: 0.24, green: 0.18, blue: 0.12)))
        var k2Head = Path()
        k2Head.addEllipse(in: CGRect(x: k2X - 4, y: baseY - h * 0.14, width: 9, height: 10))
        context.fill(k2Head, with: .color(Color(red: 0.68, green: 0.52, blue: 0.38)))
    }

    func drawMist(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Highland mist — soft, atmospheric
        var mist1 = Path()
        mist1.addEllipse(in: CGRect(x: -w * 0.10, y: h * 0.35, width: w * 0.50, height: h * 0.15))
        context.fill(mist1, with: .color(Color(red: 0.40, green: 0.50, blue: 0.42).opacity(0.04)))

        var mist2 = Path()
        mist2.addEllipse(in: CGRect(x: w * 0.50, y: h * 0.38, width: w * 0.45, height: h * 0.12))
        context.fill(mist2, with: .color(Color(red: 0.40, green: 0.50, blue: 0.42).opacity(0.03)))

        // General atmospheric haze
        var haze = Path()
        haze.addRect(CGRect(x: 0, y: h * 0.30, width: w, height: h * 0.15))
        context.fill(haze, with: .color(Color(red: 0.35, green: 0.45, blue: 0.38).opacity(0.03)))
    }
}
