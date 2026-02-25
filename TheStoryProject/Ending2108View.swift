import SwiftUI

// MARK: - 2108 Ending
struct Ending2108View: View {
    @State private var appeared = false
    @State private var textAppeared = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.85, green: 0.90, blue: 0.82),
                    Color(red: 0.78, green: 0.86, blue: 0.75),
                    Color(red: 0.70, green: 0.80, blue: 0.68)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [Color.white.opacity(0.3), Color.clear],
                center: .init(x: 0.3, y: 0.2),
                startRadius: 0,
                endRadius: 200
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                TreeScene()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)
                    .opacity(appeared ? 1 : 0)

                VStack(spacing: 24) {
                    Text("2108")
                        .font(.system(size: 48, weight: .thin, design: .serif))
                        .foregroundColor(Color(red: 0.25, green: 0.30, blue: 0.22))
                        .tracking(8)
                        .opacity(textAppeared ? 1 : 0)

                    Text("Under the same tree.\nTogether.\nStill.")
                        .font(.system(size: 17, weight: .light, design: .serif))
                        .foregroundColor(Color(red: 0.30, green: 0.35, blue: 0.26))
                        .lineSpacing(10)
                        .multilineTextAlignment(.center)
                        .italic()
                        .opacity(textAppeared ? 1 : 0)

                    Text("That was always the plan.")
                        .font(.system(size: 13, weight: .light, design: .serif))
                        .foregroundColor(Color(red: 0.40, green: 0.45, blue: 0.36).opacity(0.7))
                        .tracking(1)
                        .padding(.top, 8)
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
            drawGround(context: context, size: size)
            drawTrunk(context: context, size: size)
            drawCanopy(context: context, size: size)
            drawMarkers(context: context, size: size)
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
        for offset in [-24.0, 24.0] {
            var marker = Path()
            marker.move(to: CGPoint(x: w*0.50+offset, y: h*0.72))
            marker.addLine(to: CGPoint(x: w*0.50+offset, y: h*0.78))
            context.stroke(marker, with: .color(Color(red: 0.35, green: 0.28, blue: 0.20).opacity(0.4)), lineWidth: 2)
            var stone = Path()
            stone.addRoundedRect(
                in: CGRect(x: w*0.50+offset-8, y: h*0.72-14, width: 16, height: 14),
                cornerSize: CGSize(width: 3, height: 3)
            )
            context.fill(stone, with: .color(Color(red: 0.65, green: 0.60, blue: 0.55).opacity(0.5)))
        }
    }
}
