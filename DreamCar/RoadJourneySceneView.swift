import SwiftUI

/// Yol üzerinde ilerleyen araba — şimdilik güçlü bir 3B *hissi* (perspektif + ölçek + derinlik).
/// İleride `Model3D` / RealityKit ile gerçek araç modeli bu katmanın yerine veya üstüne bağlanacak.
struct RoadJourneySceneView: View {
    var progress: Double
    var maxDistanceMeters: Double
    var carName: String

    private var t: Double { min(max(progress, 0), 1) }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                skyLayer(width: w, height: h)
                roadLayer(width: w, height: h)
                distanceBadge
                carStack(width: w, height: h)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(height: 320)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .strokeBorder(.white.opacity(0.25), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.18), radius: 16, y: 8)
    }

    private var distanceBadge: some View {
        let meters = ProgressCalculator.visualDistance(maxDistanceMeters: maxDistanceMeters, progress: t)
        return VStack {
            Text("Arabanız yaklaşık")
                .font(.caption.weight(.medium))
                .foregroundStyle(.white.opacity(0.9))
            Text("\(Int(meters.rounded())) metre uzakta")
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)
            Text(carName)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.75))
                .lineLimit(1)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial, in: Capsule())
        .padding(.top, 16)
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private func skyLayer(width: CGFloat, height: CGFloat) -> some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.25, green: 0.45, blue: 0.95),
                    Color(red: 0.65, green: 0.82, blue: 1.0),
                    Color(red: 0.88, green: 0.93, blue: 0.98),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.yellow.opacity(0.95), .orange.opacity(0.35), .clear],
                        center: .center,
                        startRadius: 4,
                        endRadius: 90
                    )
                )
                .frame(width: 100, height: 100)
                .offset(x: width * 0.22, y: -height * 0.08)
                .blur(radius: 0.5)
        }
    }

    private func roadLayer(width: CGFloat, height: CGFloat) -> some View {
        Canvas { ctx, size in
            var horizonY = size.height * 0.42
            let bottomY = size.height + 8
            let topW = size.width * 0.12
            let botW = size.width * 0.92

            var road = Path()
            road.move(to: CGPoint(x: size.width / 2 - topW / 2, y: horizonY))
            road.addLine(to: CGPoint(x: size.width / 2 + topW / 2, y: horizonY))
            road.addLine(to: CGPoint(x: size.width / 2 + botW / 2, y: bottomY))
            road.addLine(to: CGPoint(x: size.width / 2 - botW / 2, y: bottomY))
            road.closeSubpath()
            ctx.fill(road, with: .color(Color(red: 0.18, green: 0.2, blue: 0.24)))

            let dashCount = 10
            for i in 0..<dashCount {
                let p = Double(i) / Double(dashCount - 1)
                let y = horizonY + CGFloat(p) * (bottomY - horizonY) * 0.88
                let halfWAtY = (topW / 2) + CGFloat(p) * ((botW / 2) - (topW / 2))
                let dashLen: CGFloat = 10 + CGFloat(p) * 22
                var dash = Path()
                dash.move(to: CGPoint(x: size.width / 2 - dashLen / 2, y: y))
                dash.addLine(to: CGPoint(x: size.width / 2 + dashLen / 2, y: y))
                ctx.stroke(
                    dash,
                    with: .color(.white.opacity(0.22 + p * 0.35)),
                    style: StrokeStyle(lineWidth: 2 + CGFloat(p) * 3, lineCap: .round)
                )
            }
        }
        .rotation3DEffect(.degrees(-8 * (1 - t)), axis: (x: 1, y: 0, z: 0), anchor: .center, perspective: 0.45)
    }

    private func carStack(width: CGFloat, height: CGFloat) -> some View {
        let farY = -height * 0.2
        let nearY = height * 0.14
        let y = farY + (nearY - farY) * t
        let scale = 0.38 + 0.62 * t
        let blur: CGFloat = (1 - t) * 1.2

        return ZStack {
            Ellipse()
                .fill(.black.opacity(0.22 + 0.2 * t))
                .frame(width: 120 * scale, height: 28 * scale)
                .offset(y: y + 36 * scale)
                .blur(radius: 4)

            Image(systemName: "car.side.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .scaleEffect(scale)
                .blur(radius: blur)
                .foregroundStyle(
                    LinearGradient(
                        colors: [
                            Color(red: 0.92, green: 0.2, blue: 0.22),
                            Color(red: 0.55, green: 0.08, blue: 0.1),
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: .black.opacity(0.35), radius: 8, y: 4)
                .offset(y: y)
                .rotation3DEffect(
                    .degrees(12 * (1 - t)),
                    axis: (x: 1, y: 0, z: 0),
                    perspective: 0.55
                )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

#Preview {
    RoadJourneySceneView(progress: 0.35, maxDistanceMeters: 100, carName: "Örnek GT")
        .padding()
        .background(Color.gray.opacity(0.2))
}
