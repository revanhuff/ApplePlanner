import SwiftUI
import simd

struct FBMWarpingShader: ViewModifier {
    
    private let startDate = Date()
    var colorA: Binding<Color>
    var colorB: Binding<Color>
    var colorC: Binding<Color>
    
    func body(content: Content) -> some View {
        TimelineView(.periodic(from: .now, by: 1.0 / 10.0)) { _ in
            content.visualEffect { content, proxy in
                content.colorEffect(
                    ShaderLibrary.fbmWarpingShader(
                        .float2(proxy.size),
                        .float(startDate.timeIntervalSinceNow),
                        .float3(colorA.wrappedValue.r, colorA.wrappedValue.g, colorA.wrappedValue.b),
                        .float3(colorB.wrappedValue.r, colorB.wrappedValue.g, colorB.wrappedValue.b),
                        .float3(colorC.wrappedValue.r, colorC.wrappedValue.g, colorC.wrappedValue.b)
                    )
                )
            }
        }
    }
}

extension View {
    func fbmWarpingShader(colorA: Binding<Color>, colorB: Binding<Color>, colorC: Binding<Color>) -> some View {
        modifier(FBMWarpingShader(colorA: colorA, colorB: colorB, colorC: colorC))
    }
    
    func fbmWarpingShader(colorA: Color, colorB: Color, colorC: Color) -> some View {
        fbmWarpingShader(
            colorA: .constant(colorA),
            colorB: .constant(colorB),
            colorC: .constant(colorC)
        )
    }
    
    func fbmWarpingShader(colorA: Binding<Color>, colorB: Binding<Color>) -> some View {
        fbmWarpingShader(colorA: colorA, colorB: colorB, colorC: .constant(Color.gray))
    }
    
    func fbmWarpingShader(colorA: Color, colorB: Color) -> some View {
        fbmWarpingShader(
            colorA: .constant(colorA),
            colorB: .constant(colorB),
            colorC: .constant(Color.gray)
        )
    }
    
    func fbmWarpingShader() -> some View {
        fbmWarpingShader(
            colorA: .constant(Color(red: 244.0/255.0, green: 184.0/255.0, blue: 228.0/255.0)),
            colorB: .constant(Color(red: 133.0/255.0, green: 193.0/255.0, blue: 228.0/255.0)),
            colorC: .constant(Color(red: 48.0/255.0, green: 52.0/255.0, blue: 70.0/255.0))
        )
    }
}
