import SwiftUI

struct MainMenuViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showContentGatesOfHelios = false
    @State private var selectedButtonGatesOfHelios: String?
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                HStack {
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.onboardingGatesOfHelios)
                        }
                    } content: {
                        Image("btn_onboardGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                            .opacity(showContentGatesOfHelios ? 1 : 0)
                    }
                    Spacer()
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.settingsGatesOfHelios)
                        }
                    } content: {
                        Image("btn_settingsGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                            .opacity(showContentGatesOfHelios ? 1 : 0)
                    }
                }
                    .padding(.horizontal)
                Spacer()
                
                Image("logo_gameGatesOfHelios")
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 20)
                    .opacity(showContentGatesOfHelios ? 1 : 0)
                
                Spacer()
                VStack(spacing: 17) {
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                gameManagerGatesOfHelios.startNewGameGatesOfHelios(mode: .twoPlayerGatesOfHelios)
                            }
                        }
                    } content: {
                        Image("btn_startGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 90)
                            .offset(y: showContentGatesOfHelios ? 0 : -50)
                    }
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.skinsGatesOfHelios)
                        }
                    } content: {
                        Image("btn_skinsGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                            .offset(y: showContentGatesOfHelios ? 0 : 50)
                    }
                }
                .opacity(showContentGatesOfHelios ? 1 : 0)
                
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                showContentGatesOfHelios = true
            }
        }
    }
}

struct MenuButtonGatesOfHelios: View {
    let title: String
    let icon: String
    let isSelected: Bool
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
                    .font(.system(size: 20, weight: .semibold))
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
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.2, green: 0.3, blue: 0.6),
                                Color(red: 0.3, green: 0.4, blue: 0.7)
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(
                                isSelected ? Color(red: 0.9, green: 0.8, blue: 0.2) : Color.white.opacity(0.3),
                                lineWidth: isSelected ? 2 : 1
                            )
                    )
            )
            .scaleEffect(isPressedGatesOfHelios ? 0.95 : 1.0)
            .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 3)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ZStack {
        Image("bg_mianGatesOfHelios")
            .resizable()
            .ignoresSafeArea(.all)
        MainMenuViewGatesOfHelios(gameManagerGatesOfHelios: GameManagerGatesOfHelios())
    }
}
