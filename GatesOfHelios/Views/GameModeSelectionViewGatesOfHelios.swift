import SwiftUI

struct GameModeSelectionViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showContentGatesOfHelios = false
    @State private var selectedModeGatesOfHelios: GameModeGatesOfHelios?
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.1, blue: 0.3),
                    Color(red: 0.2, green: 0.1, blue: 0.4),
                    Color(red: 0.1, green: 0.2, blue: 0.5)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ForEach(0..<30, id: \.self) { index in
                Circle()
                    .fill(Color.white)
                    .frame(width: CGFloat.random(in: 1...2))
                    .position(
                        x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                        y: CGFloat.random(in: 0...UIScreen.main.bounds.height)
                    )
                    .opacity(Double.random(in: 0.3...0.6))
            }
            
            VStack(spacing: 0) {
                VStack(spacing: 10) {
                    Text("SELECT GAME MODE")
                        .font(.custom("Avenir-Black", size: 28))
                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.2))
                        .opacity(showContentGatesOfHelios ? 1 : 0)
                        .offset(y: showContentGatesOfHelios ? 0 : -30)
                    
                    Text("Choose your challenge")
                        .font(.custom("Avenir-Medium", size: 16))
                        .foregroundColor(.white.opacity(0.7))
                        .opacity(showContentGatesOfHelios ? 1 : 0)
                        .offset(y: showContentGatesOfHelios ? 0 : -30)
                }
                .padding(.top, 60)
                .padding(.bottom, 80)
                
                VStack(spacing: 30) {
                    GameModeButtonGatesOfHelios(
                        title: "VS AI",
                        subtitle: "Challenge the divine intelligence",
                        icon: "brain.head.profile",
                        color: Color(red: 0.8, green: 0.6, blue: 0.9),
                        isSelected: selectedModeGatesOfHelios == .aiGatesOfHelios,
                        gameManagerGatesOfHelios: gameManagerGatesOfHelios
                    ) {
                        selectedModeGatesOfHelios = .aiGatesOfHelios
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            gameManagerGatesOfHelios.startNewGameGatesOfHelios(mode: .aiGatesOfHelios)
                        }
                    }
                    
                    GameModeButtonGatesOfHelios(
                        title: "VS PLAYER",
                        subtitle: "Battle against a friend",
                        icon: "person.2.fill",
                        color: Color(red: 0.6, green: 0.8, blue: 0.9),
                        isSelected: selectedModeGatesOfHelios == .twoPlayerGatesOfHelios,
                        gameManagerGatesOfHelios: gameManagerGatesOfHelios
                    ) {
                        selectedModeGatesOfHelios = .twoPlayerGatesOfHelios
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            gameManagerGatesOfHelios.startNewGameGatesOfHelios(mode: .twoPlayerGatesOfHelios)
                        }
                    }
                }
                .opacity(showContentGatesOfHelios ? 1 : 0)
                .offset(y: showContentGatesOfHelios ? 0 : 50)
                
                Spacer()
                
                ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                    gameManagerGatesOfHelios.navigateToGatesOfHelios(.mainMenuGatesOfHelios)
                } content: {
                    Text("BACK")
                }
                .foregroundColor(.white)
                .padding(.horizontal, 40)
                .padding(.vertical, 15)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color.white.opacity(0.2))
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                )
                .opacity(showContentGatesOfHelios ? 1 : 0)
                .offset(y: showContentGatesOfHelios ? 0 : 30)
                .padding(.bottom, 50)
            }
            .padding(.horizontal, 40)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                showContentGatesOfHelios = true
            }
        }
    }
}

struct GameModeButtonGatesOfHelios: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let isSelected: Bool
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    let action: () -> Void
    
    @State private var isPressedGatesOfHelios = false
    
    var body: some View {
        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressedGatesOfHelios = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressedGatesOfHelios = false
                action()
            }
        } content: {
            HStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.2))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: icon)
                        .font(.system(size: 25))
                        .foregroundColor(color)
                }
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.custom("Avenir-Black", size: 20))
                        .foregroundColor(.white)
                    
                    Text(subtitle)
                        .font(.custom("Avenir-Medium", size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white.opacity(0.6))
            }
            .padding(.horizontal, 25)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 20)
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
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                isSelected ? color : Color.white.opacity(0.3),
                                lineWidth: isSelected ? 2 : 1
                            )
                    )
            )
            .scaleEffect(isPressedGatesOfHelios ? 0.98 : 1.0)
            .shadow(color: Color.black.opacity(0.3), radius: 8, x: 0, y: 4)
        }
    }
}

#Preview {
    GameModeSelectionViewGatesOfHelios(gameManagerGatesOfHelios: GameManagerGatesOfHelios())
} 
