import SwiftUI

struct FBMWarpingShader: ViewModifier {
    private let startDate = Date()
    func body(content: Content) -> some View {
        TimelineView(.periodic(from: .now, by: 1.0 / 5.0)) { _ in
            content.visualEffect { content, proxy in
                content.colorEffect(
                    ShaderLibrary.fbmWarpingShader(
                        .float2(proxy.size),
                        .float(startDate.timeIntervalSinceNow)
                    )
                )
            }
        }
    }
}

extension View {
    func fbmWarpingShader() -> some View {
        modifier(FBMWarpingShader())
    }
}
