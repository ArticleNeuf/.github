import SwiftUI

private func velours(_ n: Int) -> Color {
    Color(.sRGB, red: Double(n >> 16) / 255, green: Double((n >> 8) & 255) / 255, blue: Double(n & 255) / 255)
}

/// Le panneau de droite est au premier plan. Les deux autres coulissent sur le même axe.
private struct Panneau: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        func pt(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }
        p.move(to: pt(486, 369))
        p.addQuadCurve(to: pt(567, 251), control: pt(486, 284))
        p.addLine(to: pt(770, 170))
        p.addCurve(to: pt(884, 250), control1: pt(838, 143), control2: pt(884, 174))
        p.addLine(to: pt(884, 655))
        p.addQuadCurve(to: pt(803, 773), control: pt(884, 740))
        p.addLine(to: pt(600, 854))
        p.addCurve(to: pt(486, 774), control1: pt(532, 881), control2: pt(486, 850))
        p.closeSubpath()
        return p
    }
}

struct SigneCoulisse: View {
    private let pas: CGFloat = 174
    private let couleurs = [
        [0xFC257A, 0x9E0B45, 0xF40C73],
        [0xFF695E, 0xE4184D, 0xFF8A3B],
        [0xFF9695, 0xFF4F87, 0xFFF9E8]
    ]

    private func couche(_ i: Int) -> some View {
        let c = couleurs[i].map(velours)
        let blanc = Color.white.opacity(i == 2 ? 0.96 : 0.68)
        let bord = LinearGradient(colors: [blanc, c[0], .clear, c[2], blanc],
                                  startPoint: .topLeading, endPoint: .bottomTrailing)
        let forme = Panneau()
        return ZStack {
            forme.fill(LinearGradient(colors: c, startPoint: .init(x: 0.39, y: 0.14),
                                      endPoint: .init(x: 0.74, y: 0.82)))
            ZStack {
                if i > 0 {
                    forme.fill(LinearGradient(colors: [.white.opacity(0.38), .white.opacity(0.08), .white.opacity(0.28)],
                                              startPoint: .topLeading, endPoint: .bottomTrailing))
                        .offset(x: -pas)
                }
                RadialGradient(colors: [c[2].opacity(0.67), .clear], center: .init(x: 0.72, y: 0.81),
                               startRadius: 0, endRadius: 410)
                forme.stroke(bord, lineWidth: 30).blur(radius: 22)
                forme.stroke(bord, lineWidth: 6).blur(radius: 5)
                forme.stroke(LinearGradient(colors: [blanc, .white.opacity(0.2), blanc],
                                            startPoint: .top, endPoint: .bottom), lineWidth: 4)
            }.clipShape(forme)
        }
        .offset(x: CGFloat(i - 2) * pas)
        .shadow(color: c[0].opacity(i == 2 ? 0.33 : 0.26), radius: 37)
    }

    var body: some View {
        ZStack { ForEach(0..<3, id: \.self) { i in couche(i) } }
            .frame(width: 1024, height: 1024)
    }

    var fond: some View {
        LinearGradient(colors: [0x410F29, 0x200B21, 0x330E0B].map(velours),
                       startPoint: .topLeading, endPoint: .bottomTrailing)
            .overlay(EllipticalGradient(colors: [velours(0xE61855).opacity(0.38), .clear],
                                        center: .center, startRadiusFraction: 0, endRadiusFraction: 0.53))
    }
}
