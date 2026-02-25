import SwiftUI

// MARK: - Neighbor Scene (Node 3)
// Cool blue — The Office palette, four-story walk-up hallway, the sprint upstairs
struct NeighborSceneView: View {
    let selectedChoice: Int?

    var body: some View {
        Canvas { context, size in
            drawBackground(context: context, size: size)
            drawBuilding(context: context, size: size)
            drawStairs(context: context, size: size)
            drawFigures(context: context, size: size)
            drawStreetlight(context: context, size: size)
        }
    }

    func drawBackground(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var sky = Path()
        sky.addRect(CGRect(x: 0, y: 0, width: w, height: h))
        context.fill(sky, with: .color(Color(red: 0.05, green: 0.07, blue: 0.14)))

        // Stars — fewer, urban sky
        let stars: [(Double, Double, Double)] = [
            (0.12, 0.06, 0.8), (0.30, 0.04, 1.0), (0.55, 0.08, 0.7),
            (0.78, 0.05, 0.9), (0.90, 0.10, 0.6)
        ]
        for (sx, sy, sr) in stars {
            var s = Path()
            s.addEllipse(in: CGRect(x: w * sx, y: h * sy, width: sr, height: sr))
            context.fill(s, with: .color(.white.opacity(0.35)))
        }
    }

    func drawBuilding(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Main building facade
        var building = Path()
        building.addRect(CGRect(x: w * 0.20, y: h * 0.10, width: w * 0.55, height: h * 0.78))
        context.fill(building, with: .color(Color(red: 0.12, green: 0.14, blue: 0.20)))

        // Brick texture lines
        for i in 0..<20 {
            var brick = Path()
            let by = h * 0.10 + Double(i) * (h * 0.78 / 20)
            brick.move(to: CGPoint(x: w * 0.20, y: by))
            brick.addLine(to: CGPoint(x: w * 0.75, y: by))
            context.stroke(brick, with: .color(Color(red: 0.16, green: 0.18, blue: 0.25).opacity(0.4)), lineWidth: 0.5)
        }

        // Windows — four stories, lit and unlit
        let windowData: [(Double, Double, Bool)] = [
            // Floor 1 (bottom — slow neighbor)
            (0.28, 0.72, true), (0.42, 0.72, true),
            // Floor 2
            (0.28, 0.55, false), (0.42, 0.55, false),
            // Floor 3
            (0.28, 0.38, false), (0.42, 0.38, false),
            // Floor 4 (top — her apartment, lit warm)
            (0.28, 0.20, true), (0.42, 0.20, true),
        ]
        for (wx, wy, lit) in windowData {
            var win = Path()
            win.addRoundedRect(in: CGRect(x: w * wx, y: h * wy, width: w * 0.10, height: h * 0.10),
                               cornerSize: CGSize(width: 1, height: 1))
            if lit && wy < 0.30 {
                // Her apartment — warm amber glow
                context.fill(win, with: .color(Color(red: 0.85, green: 0.65, blue: 0.30).opacity(0.45)))
            } else if lit {
                // Neighbor — cool fluorescent
                context.fill(win, with: .color(Color(red: 0.50, green: 0.60, blue: 0.80).opacity(0.25)))
            } else {
                context.fill(win, with: .color(Color(red: 0.08, green: 0.10, blue: 0.16)))
            }
            context.stroke(win, with: .color(Color(red: 0.18, green: 0.20, blue: 0.28)), lineWidth: 1)
        }

        // Front door / entrance
        var door = Path()
        door.addRoundedRect(in: CGRect(x: w * 0.58, y: h * 0.62, width: w * 0.12, height: h * 0.26),
                            cornerSize: CGSize(width: 2, height: 2))
        context.fill(door, with: .color(Color(red: 0.16, green: 0.18, blue: 0.26)))
        // Door light
        var doorLight = Path()
        doorLight.addEllipse(in: CGRect(x: w * 0.62, y: h * 0.58, width: 8, height: 8))
        context.fill(doorLight, with: .color(Color(red: 0.60, green: 0.70, blue: 0.90).opacity(0.6)))

        // Sidewalk
        var sidewalk = Path()
        sidewalk.addRect(CGRect(x: 0, y: h * 0.88, width: w, height: h * 0.12))
        context.fill(sidewalk, with: .color(Color(red: 0.10, green: 0.12, blue: 0.18)))
    }

    func drawStairs(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Front stoop steps
        for i in 0..<3 {
            var step = Path()
            let sy = h * 0.82 + Double(i) * h * 0.02
            let sx = w * 0.56 - Double(i) * w * 0.01
            let sw = w * 0.16 + Double(i) * w * 0.02
            step.addRect(CGRect(x: sx, y: sy, width: sw, height: h * 0.02))
            context.fill(step, with: .color(Color(red: 0.14, green: 0.16, blue: 0.22)))
        }

        // Railing
        var rail = Path()
        rail.move(to: CGPoint(x: w * 0.57, y: h * 0.88))
        rail.addLine(to: CGPoint(x: w * 0.58, y: h * 0.76))
        context.stroke(rail, with: .color(Color(red: 0.30, green: 0.35, blue: 0.45).opacity(0.5)), lineWidth: 2)
    }

    func drawFigures(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Two figures running toward the door — mid-stride, urgent, playful
        // Him — slightly ahead
        let himX = w * 0.52

        var himLegs = Path()
        himLegs.move(to: CGPoint(x: himX - 10, y: h * 0.88))
        himLegs.addLine(to: CGPoint(x: himX - 2, y: h * 0.74))
        context.stroke(himLegs, with: .color(Color(red: 0.18, green: 0.20, blue: 0.28)), lineWidth: 5)
        var himLeg2 = Path()
        himLeg2.move(to: CGPoint(x: himX + 6, y: h * 0.88))
        himLeg2.addLine(to: CGPoint(x: himX + 2, y: h * 0.74))
        context.stroke(himLeg2, with: .color(Color(red: 0.18, green: 0.20, blue: 0.28)), lineWidth: 5)

        var himTorso = Path()
        himTorso.move(to: CGPoint(x: himX - 9, y: h * 0.74))
        himTorso.addLine(to: CGPoint(x: himX - 6, y: h * 0.56))
        himTorso.addLine(to: CGPoint(x: himX + 8, y: h * 0.55))
        himTorso.addLine(to: CGPoint(x: himX + 10, y: h * 0.74))
        context.fill(himTorso, with: .color(Color(red: 0.22, green: 0.25, blue: 0.35)))

        var himHead = Path()
        himHead.addEllipse(in: CGRect(x: himX - 8, y: h * 0.46, width: 16, height: 18))
        context.fill(himHead, with: .color(Color(red: 0.65, green: 0.50, blue: 0.38)))

        // Arm forward — reaching for door
        var himArm = Path()
        himArm.move(to: CGPoint(x: himX + 6, y: h * 0.60))
        himArm.addQuadCurve(to: CGPoint(x: himX + 20, y: h * 0.54),
                            control: CGPoint(x: himX + 14, y: h * 0.56))
        context.stroke(himArm, with: .color(Color(red: 0.50, green: 0.38, blue: 0.28)), lineWidth: 2.5)

        // Her — just behind, key out
        let herX = w * 0.40

        var herLegs = Path()
        herLegs.move(to: CGPoint(x: herX - 8, y: h * 0.88))
        herLegs.addLine(to: CGPoint(x: herX, y: h * 0.76))
        context.stroke(herLegs, with: .color(Color(red: 0.22, green: 0.18, blue: 0.14)), lineWidth: 4)
        var herLeg2 = Path()
        herLeg2.move(to: CGPoint(x: herX + 10, y: h * 0.88))
        herLeg2.addLine(to: CGPoint(x: herX + 4, y: h * 0.76))
        context.stroke(herLeg2, with: .color(Color(red: 0.22, green: 0.18, blue: 0.14)), lineWidth: 4)

        var herTorso = Path()
        herTorso.move(to: CGPoint(x: herX - 8, y: h * 0.76))
        herTorso.addLine(to: CGPoint(x: herX - 5, y: h * 0.58))
        herTorso.addLine(to: CGPoint(x: herX + 7, y: h * 0.57))
        herTorso.addLine(to: CGPoint(x: herX + 9, y: h * 0.76))
        context.fill(herTorso, with: .color(Color(red: 0.35, green: 0.28, blue: 0.42)))

        var herHead = Path()
        herHead.addEllipse(in: CGRect(x: herX - 7, y: h * 0.48, width: 14, height: 16))
        context.fill(herHead, with: .color(Color(red: 0.75, green: 0.58, blue: 0.42)))

        var hair = Path()
        hair.move(to: CGPoint(x: herX - 7, y: h * 0.53))
        hair.addQuadCurve(to: CGPoint(x: herX + 7, y: h * 0.53),
                          control: CGPoint(x: herX, y: h * 0.45))
        hair.addLine(to: CGPoint(x: herX + 9, y: h * 0.58))
        hair.addLine(to: CGPoint(x: herX - 9, y: h * 0.58))
        context.fill(hair, with: .color(Color(red: 0.32, green: 0.20, blue: 0.12)))

        // Her arm — key extended forward
        var herArm = Path()
        herArm.move(to: CGPoint(x: herX + 5, y: h * 0.62))
        herArm.addQuadCurve(to: CGPoint(x: herX + 22, y: h * 0.56),
                            control: CGPoint(x: herX + 14, y: h * 0.58))
        context.stroke(herArm, with: .color(Color(red: 0.60, green: 0.45, blue: 0.32)), lineWidth: 2.5)
        // Key glint
        var key = Path()
        key.addEllipse(in: CGRect(x: herX + 21, y: h * 0.55, width: 3, height: 3))
        context.fill(key, with: .color(Color(red: 0.75, green: 0.80, blue: 0.95).opacity(0.7)))
    }

    func drawStreetlight(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Streetlight — cool blue-white glow
        var pole = Path()
        pole.move(to: CGPoint(x: w * 0.88, y: h * 0.88))
        pole.addLine(to: CGPoint(x: w * 0.88, y: h * 0.15))
        context.stroke(pole, with: .color(Color(red: 0.25, green: 0.28, blue: 0.35)), lineWidth: 3)

        var arm = Path()
        arm.move(to: CGPoint(x: w * 0.88, y: h * 0.18))
        arm.addQuadCurve(to: CGPoint(x: w * 0.80, y: h * 0.16),
                         control: CGPoint(x: w * 0.85, y: h * 0.14))
        context.stroke(arm, with: .color(Color(red: 0.25, green: 0.28, blue: 0.35)), lineWidth: 2)

        // Light
        var bulb = Path()
        bulb.addEllipse(in: CGRect(x: w * 0.79, y: h * 0.15, width: 5, height: 5))
        context.fill(bulb, with: .color(Color(red: 0.70, green: 0.80, blue: 1.0).opacity(0.8)))

        // Glow cone
        var glow = Path()
        glow.addEllipse(in: CGRect(x: w * 0.65, y: h * 0.10, width: w * 0.30, height: h * 0.50))
        context.fill(glow, with: .color(Color(red: 0.45, green: 0.55, blue: 0.80).opacity(0.06)))
    }
}
