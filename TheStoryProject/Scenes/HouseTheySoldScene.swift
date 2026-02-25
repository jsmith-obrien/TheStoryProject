import SwiftUI

// MARK: - The House They Sold Scene (Node 10)
// Warm amber — nostalgia, kids when small, letting go
struct HouseTheySoldSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawHouse(context: context, size: size)
            drawYard(context: context, size: size)
            drawGhostFigures(context: context, size: size)
            drawLight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var bg = Path()
        bg.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(bg, with: .color(Color(red: 0.07, green: 0.05, blue: 0.02)))

        // Dusk sky
        var dusk = Path()
        dusk.addRect(CGRect(x: 0, y: h * 0.15, width: w, height: h * 0.15))
        context.fill(dusk, with: .color(Color(red: 0.14, green: 0.08, blue: 0.03).opacity(0.3)))
    }

    func drawHouse(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // House — similar to first house but seen from slight distance, receding
        var house = Path()
        house.addRect(CGRect(x: w * 0.28, y: h * 0.30, width: w * 0.44, height: h * 0.40))
        context.fill(house, with: .color(Color(red: 0.14, green: 0.10, blue: 0.06)))

        // Roof
        var roof = Path()
        roof.move(to: CGPoint(x: w * 0.25, y: h * 0.30))
        roof.addLine(to: CGPoint(x: w * 0.50, y: h * 0.12))
        roof.addLine(to: CGPoint(x: w * 0.75, y: h * 0.30))
        roof.closeSubpath()
        context.fill(roof, with: .color(Color(red: 0.10, green: 0.07, blue: 0.04)))

        // Windows — dark now, empty
        for wx in [w * 0.33, w * 0.58] {
            var win = Path()
            win.addRoundedRect(in: CGRect(x: wx, y: h * 0.38, width: w * 0.09, height: h * 0.10),
                               cornerSize: CGSize(width: 1, height: 1))
            context.fill(win, with: .color(Color(red: 0.06, green: 0.04, blue: 0.03)))
            context.stroke(win, with: .color(Color(red: 0.18, green: 0.13, blue: 0.07)), lineWidth: 1)
        }

        // Door — closed
        var door = Path()
        door.addRoundedRect(in: CGRect(x: w * 0.46, y: h * 0.48, width: w * 0.08, height: h * 0.22),
                            cornerSize: CGSize(width: 2, height: 2))
        context.fill(door, with: .color(Color(red: 0.18, green: 0.12, blue: 0.06)))

        // For sale sign
        var signPost = Path()
        signPost.move(to: CGPoint(x: w * 0.78, y: h * 0.70))
        signPost.addLine(to: CGPoint(x: w * 0.78, y: h * 0.46))
        context.stroke(signPost, with: .color(Color(red: 0.30, green: 0.22, blue: 0.14)), lineWidth: 2)

        var sign = Path()
        sign.addRoundedRect(in: CGRect(x: w * 0.74, y: h * 0.46, width: w * 0.08, height: h * 0.06),
                            cornerSize: CGSize(width: 1, height: 1))
        context.fill(sign, with: .color(Color(red: 0.80, green: 0.70, blue: 0.50).opacity(0.3)))
    }

    func drawYard(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        var ground = Path()
        ground.addRect(CGRect(x: 0, y: h * 0.70, width: w, height: h * 0.30))
        context.fill(ground, with: .color(Color(red: 0.08, green: 0.06, blue: 0.03)))

        // Tree in yard
        var trunk = Path()
        trunk.addRect(CGRect(x: w * 0.16, y: h * 0.40, width: 6, height: h * 0.30))
        context.fill(trunk, with: .color(Color(red: 0.16, green: 0.11, blue: 0.06)))

        var canopy = Path()
        canopy.addEllipse(in: CGRect(x: w * 0.10, y: h * 0.22, width: 60, height: 50))
        context.fill(canopy, with: .color(Color(red: 0.12, green: 0.16, blue: 0.08).opacity(0.5)))
    }

    func drawGhostFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Ghost/memory figures — two small children running in the yard
        // Very faint, translucent — memories, not present
        var ctx = context
        ctx.opacity = 0.18

        // Child 1 — small, running
        let c1x = w * 0.40
        var c1Body = Path()
        c1Body.move(to: CGPoint(x: c1x - 4, y: h * 0.78))
        c1Body.addLine(to: CGPoint(x: c1x - 2, y: h * 0.68))
        c1Body.addLine(to: CGPoint(x: c1x + 3, y: h * 0.68))
        c1Body.addLine(to: CGPoint(x: c1x + 5, y: h * 0.78))
        ctx.fill(c1Body, with: .color(Color(red: 0.90, green: 0.75, blue: 0.55)))

        var c1Head = Path()
        c1Head.addEllipse(in: CGRect(x: c1x - 4, y: h * 0.62, width: 8, height: 10))
        ctx.fill(c1Head, with: .color(Color(red: 0.90, green: 0.75, blue: 0.55)))

        // Child 2 — smaller, chasing
        let c2x = w * 0.52
        var c2Body = Path()
        c2Body.move(to: CGPoint(x: c2x - 3, y: h * 0.80))
        c2Body.addLine(to: CGPoint(x: c2x - 2, y: h * 0.72))
        c2Body.addLine(to: CGPoint(x: c2x + 2, y: h * 0.72))
        c2Body.addLine(to: CGPoint(x: c2x + 3, y: h * 0.80))
        ctx.fill(c2Body, with: .color(Color(red: 0.90, green: 0.75, blue: 0.55)))

        var c2Head = Path()
        c2Head.addEllipse(in: CGRect(x: c2x - 3, y: h * 0.66, width: 7, height: 9))
        ctx.fill(c2Head, with: .color(Color(red: 0.90, green: 0.75, blue: 0.55)))
    }

    func drawLight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Nostalgic amber haze
        var haze = Path()
        haze.addEllipse(in: CGRect(x: w * 0.20, y: h * 0.40, width: w * 0.50, height: h * 0.50))
        context.fill(haze, with: .color(Color(red: 1.0, green: 0.75, blue: 0.35).opacity(0.04)))
    }
}
