import SwiftUI

struct GameplayViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var oracleScaleGatesOfHelios: CGFloat = 1.0
    @State private var selectedCardIndexGatesOfHelios: Int?
    @State private var memorizeTimeLeft = 5
    
    var body: some View {
        ZStack {
            Image("bg_game_skinksGatesOfHelios")
                .resizable()
                .ignoresSafeArea(.all)
            
            VStack(spacing: 0) {
                GameTopPanelGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
                if gameManagerGatesOfHelios.showCardsGatesOfHelios && memorizeTimeLeft > 0 {
                    VStack {
                        Text("MEMORIZE CARDS")
                            .font(.custom("Lithos-Black", size: 16))
                            .foregroundColor(.white)
                        
                        ZStack {
                            Image("empty_fieldGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 40)
                            
                            Text("\(memorizeTimeLeft)")
                                .font(.custom("Lithos-Black", size: 20))
                                .foregroundColor(.yellow)
                        }
                    }
                    .padding(.top, 10)
                    .transition(.slide.combined(with: .opacity))
                }
                
                Spacer()
                GameBoardGatesOfHelios(
                    gameManagerGatesOfHelios: gameManagerGatesOfHelios,
                    showCards: gameManagerGatesOfHelios.showCardsGatesOfHelios,
                    selectedCardIndex: $selectedCardIndexGatesOfHelios
                )
                Spacer()
                OracleStoneGatesOfHelios(
                    gameManagerGatesOfHelios: gameManagerGatesOfHelios,
                    scale: $oracleScaleGatesOfHelios
                )
            }
        }
        .onAppear {
            if gameManagerGatesOfHelios.showCardsGatesOfHelios {
                startMemorizeTimer()
            }
        }
        .onChange(of: gameManagerGatesOfHelios.showCardsGatesOfHelios) { isShowing in
            if isShowing {
                memorizeTimeLeft = 5
                startMemorizeTimer()
            }
        }
    }
    
    private func startMemorizeTimer() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if memorizeTimeLeft > 0 {
                memorizeTimeLeft -= 1
            } else {
                timer.invalidate()
            }
        }
    }
}

struct GameTopPanelGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    
    var body: some View {
        HStack {
            ZStack {
                Image("player1GatesOfHelios")
                    .resizable()
                    .frame(width: 150, height: 60)
                HStack {
                    Spacer()
                    Text("\(gameManagerGatesOfHelios.gameSessionGatesOfHelios.players[0].score)")
                        .font(.custom("Lithos-Black", size: 20))
                        .foregroundStyle(.white)
                        .offset(y: 4)
                }
                .frame(width: 102)
            }
            ZStack {
                Image("player2GatesOfHelios")
                    .resizable()
                    .frame(width: 150, height: 60)
                HStack {
                    Spacer()
                    Text("\(gameManagerGatesOfHelios.gameSessionGatesOfHelios.players[1].score)")
                        .font(.custom("Lithos-Black", size: 20))
                        .foregroundStyle(.white)
                        .offset(y: 4)
                }
                .frame(width: 102)
            }
            Spacer()
            
            ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                gameManagerGatesOfHelios.pauseGameGatesOfHelios()
            } content: {
                Image("btn_pauseGatesOfHelios")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 60)
            }
        }
    }
}

struct PlayerIndicatorGatesOfHelios: View {
    let player: PlayerGatesOfHelios
    let isCurrentTurn: Bool
    
    var body: some View {
        VStack(spacing: 5) {
            HStack(spacing: 8) {

                Text(player.name)
                    .font(.custom("Avenir-Black", size: 16))
                    .foregroundColor(.white)
            }
            
            Text("\(player.score)")
                .font(.custom("Avenir-Black", size: 20))
                .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.2))
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 10)
    }
}

struct GameBoardGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    let showCards: Bool
    @Binding var selectedCardIndex: Int?
    
    var body: some View {
        VStack(spacing: 15) {
            Text("\(gameManagerGatesOfHelios.gameSessionGatesOfHelios.players[gameManagerGatesOfHelios.gameSessionGatesOfHelios.currentPlayerIndex].name) TURN")
                .font(.custom("Lithos-Black", size: 18))
                .offset(y: 2)
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
                .background(
                    Image("game_fieldGatesOfHelios")
                        .resizable()
                    
                )
            
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                ForEach(0..<9, id: \.self) { index in
                    GameCardGatesOfHelios(
                        card: gameManagerGatesOfHelios.gameSessionGatesOfHelios.cards[index],
                        showCard: showCards,
                        isSelected: selectedCardIndex == index,
                        skin: gameManagerGatesOfHelios.selectedSkinGatesOfHelios,
                        waitingForColor: gameManagerGatesOfHelios.gameSessionGatesOfHelios.waitingForColorGeneration,
                        gameManagerGatesOfHelios: gameManagerGatesOfHelios
                    ) {
                        if !gameManagerGatesOfHelios.gameSessionGatesOfHelios.cards[index].isMatched &&
                           !gameManagerGatesOfHelios.gameSessionGatesOfHelios.waitingForColorGeneration {
                            selectedCardIndex = index
                            gameManagerGatesOfHelios.selectCardGatesOfHelios(at: index)
                            
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                selectedCardIndex = nil
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct GameCardGatesOfHelios: View {
    let card: CardGatesOfHelios
    let showCard: Bool
    let isSelected: Bool
    let skin: CardSkinGatesOfHelios
    let waitingForColor: Bool
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    let action: () -> Void
    
    @State private var isPressedGatesOfHelios = false
    @State private var isFlippedGatesOfHelios = false
    @State private var flipDegreeGatesOfHelios: Double = 0
    
    var body: some View {
        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressedGatesOfHelios = true
            }
            
            if !waitingForColor && !card.isMatched {
                withAnimation(.easeInOut(duration: 0.3)) {
                    flipDegreeGatesOfHelios += 360
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressedGatesOfHelios = false
                action()
            }
        } content: {
            ZStack {
                cardContentGatesOfHelios()
            }
            .scaleEffect(isPressedGatesOfHelios ? 0.95 : 1.0)
        }
        .disabled(card.isMatched || waitingForColor)
    }
    
    private func cardContentGatesOfHelios() -> some View {
        ZStack {
            if showCard || card.isMatched {
                Image(card.color.imageName)
                    .resizable()
                    .frame(width: 80, height: 80)
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.1).combined(with: .opacity),
                        removal: .scale(scale: 0.1).combined(with: .opacity)
                    ))
            } else {
                Image(skin.imageName)
                    .resizable()
                    .frame(width: 80, height: 80)
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.1).combined(with: .opacity),
                        removal: .scale(scale: 0.1).combined(with: .opacity)
                    ))
            }
        }
        .rotation3DEffect(
            .degrees(flipDegreeGatesOfHelios),
            axis: (x: 0, y: 1, z: 0)
        )
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: showCard)
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: card.isMatched)
    }
}

struct OracleStoneGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @Binding var scale: CGFloat
    
    var body: some View {
        VStack(spacing: 15) {
            ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    scale = 0.8
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        scale = 1.0
                    }
                }
                
                gameManagerGatesOfHelios.revealOracleStoneGatesOfHelios()
            } content: {
                ZStack {
                    Image(gameManagerGatesOfHelios.selectedSkinGatesOfHelios.imageName)
                        .resizable()
                        .frame(width: 100, height: 100)
                        .overlay(
                            Group {
                                if let revealedColor = gameManagerGatesOfHelios.gameSessionGatesOfHelios.revealedColor {
                                    Image(revealedColor.imageName)
                                        .resizable()
                                        .frame(width: 100, height: 100)
                                        .transition(.scale.combined(with: .opacity))
                                }
                            }
                        )
                        .overlay(
                            Circle()
                                .stroke(Color.yellow.opacity(0.8), lineWidth: 3)
                        )
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 1)
                        )
                }
                .scaleEffect(scale)
            }
            
            Text(gameManagerGatesOfHelios.gameSessionGatesOfHelios.waitingForColorGeneration ? "TAP TO REVEAL" : "SELECT CARD")
                .font(.custom("Lithos-Black", size: 14))
                .foregroundColor(.white.opacity(0.8))
        }
        .padding(.bottom, 30)
    }
}

#Preview {
    let gameManager = GameManagerGatesOfHelios()
    gameManager.gameSessionGatesOfHelios.initializeGameGatesOfHelios()
    gameManager.currentStateGatesOfHelios = .gameplayGatesOfHelios
    gameManager.showCardsGatesOfHelios = false
    return GameplayViewGatesOfHelios(gameManagerGatesOfHelios: gameManager)
} 
