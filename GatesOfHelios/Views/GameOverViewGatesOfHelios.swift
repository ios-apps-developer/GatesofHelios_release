import SwiftUI

struct GameOverViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showOverlayGatesOfHelios = false
    @State private var showConfettiGatesOfHelios = false
    
    var body: some View {
        ZStack {
            GameplayViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                .blur(radius: showOverlayGatesOfHelios ? 5 : 0)
                .opacity(showOverlayGatesOfHelios ? 0.3 : 1.0)
            
            if showOverlayGatesOfHelios {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                
                ZStack {
                    Image("window_game_overGatesOfHelios")
                        .resizable()
                        .frame(width: 320, height: 457)
                    VStack(spacing: 20) {
                        Spacer()
                        ZStack {
                            Image("empty_fieldGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 54)
                            Text("\(gameManagerGatesOfHelios.gameSessionGatesOfHelios.winner?.name.uppercased() ?? "GAME") WINS")
                                .font(.custom("Lithos-Black", size: 22))
                                .foregroundStyle(.white)
                                .offset(y: 4)
                        }
                        ZStack {
                            Image("small_empty_fieldGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 78)
                            VStack(spacing: 8) {
                                Spacer()
                                Text("SCORE")
                                    .font(.custom("Lithos-Black", size: 22))
                                    .foregroundStyle(.white)
                                Text("\(gameManagerGatesOfHelios.gameSessionGatesOfHelios.winner?.score ?? 0)")
                                    .font(.custom("Lithos-Black", size: 22))
                                    .foregroundStyle(.white)
                            }
                            .frame(height: 40)
                        }
                        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.mainMenuGatesOfHelios)
                        } content: {
                            Image("btn_game_menuGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 60)
                        }
                    }
                    .frame(width: 320, height: 407)
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.3)) {
                showOverlayGatesOfHelios = true
            }
        }
    }
}

struct GameOverDetailRowGatesOfHelios: View {
    let title: String
    let score: Int
    let isWinner: Bool
    
    var body: some View {
        HStack {
            Text(title)
                .font(.custom("Avenir-Black", size: 16))
                .foregroundColor(.white)
            
            Spacer()
            
            Text("\(score)")
                .font(.custom("Avenir-Black", size: 20))
                .foregroundColor(isWinner ? Color(red: 0.9, green: 0.8, blue: 0.2) : .white)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(isWinner ? Color(red: 0.9, green: 0.8, blue: 0.2).opacity(0.2) : Color.white.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(
                            isWinner ? Color(red: 0.9, green: 0.8, blue: 0.2) : Color.white.opacity(0.2),
                            lineWidth: isWinner ? 2 : 1
                        )
                )
        )
    }
}

#Preview {
    let gameManager = GameManagerGatesOfHelios()
    gameManager.gameSessionGatesOfHelios.initializeGameGatesOfHelios()
    gameManager.gameSessionGatesOfHelios.players[0].score = 5
    gameManager.gameSessionGatesOfHelios.players[1].score = 3
    gameManager.gameSessionGatesOfHelios.totalScore = 8
    gameManager.gameSessionGatesOfHelios.winner = gameManager.gameSessionGatesOfHelios.players[0]
    return GameOverViewGatesOfHelios(gameManagerGatesOfHelios: gameManager)
} 
