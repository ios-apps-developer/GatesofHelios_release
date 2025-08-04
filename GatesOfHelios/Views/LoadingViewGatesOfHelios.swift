import SwiftUI

struct LoadingViewGatesOfHelios: View {
    @State private var rotationAngleGatesOfHelios: Double = 0
    @State private var scaleGatesOfHelios: CGFloat = 0.8
    @State private var opacityGatesOfHelios: Double = 0
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Spacer()
                Image("logo_gameGatesOfHelios")
                    .resizable()
                    .scaledToFit()
                    .scaleEffect(scaleGatesOfHelios + 1)
                    .opacity(opacityGatesOfHelios)
                    .padding(.horizontal, 120)
                    .opacity(opacityGatesOfHelios)
                Spacer()
                ZStack {
                    Image("btn_yellow_circleGatesOfHelios")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .rotation3DEffect(
                            .degrees(rotationAngleGatesOfHelios),
                            axis: (x: 0, y: 1, z: 0)
                        )
                        .scaleEffect(scaleGatesOfHelios)
                        .opacity(opacityGatesOfHelios)
                }
            }
        }
        .onAppear {
            startAnimationsGatesOfHelios()
        }
    }
    
    private func startAnimationsGatesOfHelios() {
        withAnimation(.easeOut(duration: 1.0)) {
            opacityGatesOfHelios = 1.0
            scaleGatesOfHelios = 1.0
        }
        
        withAnimation(.linear(duration: 2.0).repeatForever(autoreverses: false)) {
            rotationAngleGatesOfHelios = 360
        }
        
        withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
            scaleGatesOfHelios = 1.1
        }
    }
}

#Preview {
    ZStack {
        Image("bg_mianGatesOfHelios")
            .resizable()
            .ignoresSafeArea(.all)
        LoadingViewGatesOfHelios()
    }
}
