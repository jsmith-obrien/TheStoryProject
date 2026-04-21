import SwiftUI

// MARK: - 2108 Ending
struct Ending2108View: View {
    @State private var appeared = false
    @State private var textAppeared = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.62, green: 0.78, blue: 0.90),
                    Color(red: 0.74, green: 0.86, blue: 0.92),
                    Color(red: 0.85, green: 0.90, blue: 0.82),
                    Color(red: 0.70, green: 0.80, blue: 0.68)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [Color.white.opacity(0.35), Color.clear],
                center: .init(x: 0.78, y: 0.12),
                startRadius: 0,
                endRadius: 260
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                TreeScene()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .opacity(appeared ? 1 : 0)

                VStack(spacing: 28) {
                    Text("2108")
                        .font(.system(size: 56, weight: .ultraLight, design: .serif))
                        .foregroundColor(Color(red: 0.30, green: 0.38, blue: 0.32).opacity(0.55))
                        .tracking(14)
                        .shadow(color: Color.white.opacity(0.6), radius: 8, x: 0, y: 0)
                        .opacity(textAppeared ? 1 : 0)

                    Text("Together.")
                        .font(.system(size: 22, weight: .light, design: .serif))
                        .foregroundColor(Color(red: 0.28, green: 0.34, blue: 0.24))
                        .italic()
                        .opacity(textAppeared ? 1 : 0)

                    Text("That was always the plan.")
                        .font(.system(size: 13, weight: .light, design: .serif))
                        .foregroundColor(Color(red: 0.40, green: 0.45, blue: 0.36).opacity(0.75))
                        .tracking(1)
                        .padding(.top, 4)
                        .opacity(textAppeared ? 1 : 0)
                }
                .padding(.top, 32)
            }
        }
        .onAppear {
            withAnimation(.easeIn(duration: 1.8)) { appeared = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                withAnimation(.easeIn(duration: 2.0)) { textAppeared = true }
            }
        }
    }
}

// MARK: - Tree Scene
struct TreeScene: View {
    var body: some View {
        Canvas { context, size in
            drawSky(context: context, size: size)
            drawGround(context: context, size: size)
            drawTrunk(context: context, size: size)
            drawCanopy(context: context, size: size)
            drawMarkers(context: context, size: size)
        }
    }

    func drawSky(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height

        // Sun — soft, upper right
        let sunCenter = CGPoint(x: w*0.82, y: h*0.16)
        for (r, op) in [(68.0, 0.10), (48.0, 0.18), (32.0, 0.28), (20.0, 0.55)] {
            var glow = Path()
            glow.addEllipse(in: CGRect(x: sunCenter.x-r, y: sunCenter.y-r, width: r*2, height: r*2))
            context.fill(glow, with: .color(Color(red: 1.0, green: 0.96, blue: 0.82).opacity(op)))
        }

        // Fluffy clouds
        let clouds: [(Double, Double, Double)] = [
            (0.15, 0.10, 1.0), (0.38, 0.18, 0.7), (0.68, 0.08, 0.85), (0.08, 0.22, 0.6)
        ]
        for (cx, cy, scale) in clouds {
            drawCloud(context: context, at: CGPoint(x: w*cx, y: h*cy), scale: scale)
        }

        // Birds — small distant V-shapes
        let birds: [(Double, Double, Double)] = [
            (0.52, 0.14, 1.0), (0.58, 0.17, 0.8), (0.48, 0.20, 0.7), (0.62, 0.22, 0.6)
        ]
        for (bx, by, scale) in birds {
            var bird = Path()
            let s = 6.0 * scale
            let x = w*bx, y = h*by
            bird.move(to: CGPoint(x: x-s, y: y))
            bird.addQuadCurve(to: CGPoint(x: x, y: y-s*0.3), control: CGPoint(x: x-s*0.5, y: y-s*0.6))
            bird.addQuadCurve(to: CGPoint(x: x+s, y: y), control: CGPoint(x: x+s*0.5, y: y-s*0.6))
            context.stroke(bird, with: .color(Color(red: 0.30, green: 0.35, blue: 0.40).opacity(0.55)), lineWidth: 1.3)
        }
    }

    func drawCloud(context: GraphicsContext, at p: CGPoint, scale: Double) {
        let puffs: [(Double, Double, Double)] = [
            (-18, 0, 22), (-6, -8, 26), (8, -6, 24), (18, 2, 20), (2, 4, 22)
        ]
        for (dx, dy, r) in puffs {
            var puff = Path()
            let rr = r * scale
            puff.addEllipse(in: CGRect(x: p.x + dx*scale - rr, y: p.y + dy*scale - rr, width: rr*2, height: rr*2))
            context.fill(puff, with: .color(Color.white.opacity(0.75)))
        }
        for (dx, dy, r) in puffs {
            var puff = Path()
            let rr = r * scale * 0.85
            puff.addEllipse(in: CGRect(x: p.x + dx*scale - rr, y: p.y + dy*scale - rr + 2, width: rr*2, height: rr*2))
            context.fill(puff, with: .color(Color.white.opacity(0.35)))
        }
    }

    func drawGround(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var ground = Path()
        ground.addRect(CGRect(x: 0, y: h*0.75, width: w, height: h*0.25))
        context.fill(ground, with: .color(Color(red: 0.55, green: 0.65, blue: 0.45).opacity(0.4)))
        for i in stride(from: 0.0, to: w, by: 8) {
            var blade = Path()
            blade.move(to: CGPoint(x: i, y: h*0.75))
            blade.addQuadCurve(
                to: CGPoint(x: i+3, y: h*0.75-12),
                control: CGPoint(x: i+6, y: h*0.75-8)
            )
            context.stroke(blade, with: .color(Color(red: 0.45, green: 0.58, blue: 0.35).opacity(0.3)), lineWidth: 1)
        }
    }

    func drawTrunk(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        var trunk = Path()
        trunk.move(to: CGPoint(x: w*0.46, y: h*0.75))
        trunk.addQuadCurve(to: CGPoint(x: w*0.44, y: h*0.20), control: CGPoint(x: w*0.43, y: h*0.50))
        trunk.addLine(to: CGPoint(x: w*0.56, y: h*0.20))
        trunk.addQuadCurve(to: CGPoint(x: w*0.54, y: h*0.75), control: CGPoint(x: w*0.57, y: h*0.50))
        context.fill(trunk, with: .color(Color(red: 0.42, green: 0.30, blue: 0.18)))
        for i in 0..<5 {
            var bark = Path()
            let by = h*0.30 + Double(i)*(h*0.40/5)
            bark.move(to: CGPoint(x: w*0.45, y: by))
            bark.addQuadCurve(to: CGPoint(x: w*0.55, y: by+5), control: CGPoint(x: w*0.50, y: by-3))
            context.stroke(bark, with: .color(Color(red: 0.32, green: 0.22, blue: 0.12).opacity(0.5)), lineWidth: 1.5)
        }
    }

    func drawCanopy(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        let layers: [(Double,Double,Double,Double,Double)] = [
            (0.50,0.22,180,130,0.55),(0.42,0.28,140,110,0.50),
            (0.58,0.26,150,115,0.48),(0.50,0.12,160,120,0.45),
            (0.38,0.18,120,100,0.40),(0.62,0.20,130,105,0.40)
        ]
        for (cx,cy,cw,ch,op) in layers {
            var canopy = Path()
            canopy.addEllipse(in: CGRect(x: w*cx-cw/2, y: h*cy-ch/2, width: cw, height: ch))
            context.fill(canopy, with: .color(Color(red: 0.38, green: 0.55, blue: 0.30).opacity(op)))
        }
        for i in 0..<6 {
            var dapple = Path()
            let dx = w*(0.30 + Double(i)*0.08)
            let dy = h*(0.40 + (i.isMultiple(of: 2) ? 0.05 : 0.0))
            dapple.addEllipse(in: CGRect(x: dx, y: dy, width: 18, height: 12))
            context.fill(dapple, with: .color(Color.white.opacity(0.18)))
        }
    }

    func drawMarkers(context: GraphicsContext, size: CGSize) {
        let w = size.width; let h = size.height
        for offset in [-34.0, 34.0] {
            let cx = w*0.50 + offset
            let baseY = h*0.78
            let topY = h*0.62

            // Shadow beneath plaque
            var shadow = Path()
            shadow.addEllipse(in: CGRect(x: cx-18, y: baseY-2, width: 36, height: 6))
            context.fill(shadow, with: .color(Color.black.opacity(0.18)))

            // Plaque body — stone slab
            var stone = Path()
            stone.addRoundedRect(
                in: CGRect(x: cx-22, y: topY, width: 44, height: baseY-topY),
                cornerSize: CGSize(width: 5, height: 5)
            )
            context.fill(stone, with: .color(Color(red: 0.58, green: 0.55, blue: 0.52)))

            // Plaque highlight edge
            var highlight = Path()
            highlight.addRoundedRect(
                in: CGRect(x: cx-22, y: topY, width: 44, height: 3),
                cornerSize: CGSize(width: 2, height: 2)
            )
            context.fill(highlight, with: .color(Color(red: 0.78, green: 0.75, blue: 0.72)))

            // Plaque border
            var border = Path()
            border.addRoundedRect(
                in: CGRect(x: cx-22, y: topY, width: 44, height: baseY-topY),
                cornerSize: CGSize(width: 5, height: 5)
            )
            context.stroke(border, with: .color(Color(red: 0.35, green: 0.32, blue: 0.28).opacity(0.6)), lineWidth: 1.2)

            // Engraving lines
            for i in 0..<3 {
                var line = Path()
                let ly = topY + 6 + Double(i)*5
                line.move(to: CGPoint(x: cx-14, y: ly))
                line.addLine(to: CGPoint(x: cx+14, y: ly))
                context.stroke(line, with: .color(Color(red: 0.30, green: 0.28, blue: 0.24).opacity(0.45)), lineWidth: 0.8)
            }
        }
    }
}
