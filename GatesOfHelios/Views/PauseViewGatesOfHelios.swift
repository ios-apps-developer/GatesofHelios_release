import SwiftUI

struct PauseViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showOverlayGatesOfHelios = false
    
    var body: some View {
        ZStack {
            GameplayViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                .blur(radius: showOverlayGatesOfHelios ? 5 : 0)
                .opacity(showOverlayGatesOfHelios ? 0.3 : 1.0)
            
            if showOverlayGatesOfHelios {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                
                ZStack {
                    Image("window_pauseGatesOfHelios")
                        .resizable()
                        .frame(width: 264, height: 235)
                    VStack(spacing: 16) {
                        Spacer()
                        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.mainMenuGatesOfHelios)
                        } content: {
                            Image("btn_game_menuGatesOfHelios")
                                .resizable()
                                .frame(width: 186, height: 60)
                        }
                        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                            gameManagerGatesOfHelios.resumeGameGatesOfHelios()
                        } content: {
                            Image("btn_contGatesOfHelios")
                                .resizable()
                                .frame(width: 186, height: 60)
                        }
                    }
                    .frame(width: 264, height: 175)
                }
                .scaleEffect(showOverlayGatesOfHelios ? 1.0 : 0.8)
                .opacity(showOverlayGatesOfHelios ? 1.0 : 0.0)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.3)) {
                showOverlayGatesOfHelios = true
            }
        }
    }
}

struct PauseButtonGatesOfHelios: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    @State private var isPressedGatesOfHelios = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressedGatesOfHelios = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressedGatesOfHelios = false
                action()
            }
        }) {
            HStack(spacing: 15) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(title)
                    .font(.custom("Avenir-Black", size: 18))
                    .foregroundColor(.white)
                
                Spacer()
            }
            .padding(.horizontal, 25)
            .padding(.vertical, 18)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(color)
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
            )
            .scaleEffect(isPressedGatesOfHelios ? 0.95 : 1.0)
            .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 3)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    let gameManager = GameManagerGatesOfHelios()
    gameManager.gameSessionGatesOfHelios.initializeGameGatesOfHelios()
    gameManager.currentStateGatesOfHelios = .pauseGatesOfHelios
    return PauseViewGatesOfHelios(gameManagerGatesOfHelios: gameManager)
} 
