import SwiftUI

struct SkinsViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showContentGatesOfHelios = false
    @State private var selectedSkinIndexGatesOfHelios = 0
    
    private let skinsGatesOfHelios = CardSkinGatesOfHelios.allCases
    
    var body: some View {
        ZStack {
            Image("bg_game_skinksGatesOfHelios")
                .resizable()
                .ignoresSafeArea(.all)
            VStack(spacing: 0) {
                HStack {
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        gameManagerGatesOfHelios.navigateToGatesOfHelios(.mainMenuGatesOfHelios)
                    } content: {
                        Image("btn_backGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                    }
                    Spacer()
                    
                    Image("skins_textGatesOfHelios")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 60)
                    
                    Spacer()
                    
                    Circle()
                        .fill(Color.clear)
                        .frame(width: 60, height: 60)
                }
                .padding(.horizontal)
                Spacer()
                Image(skinsGatesOfHelios[selectedSkinIndexGatesOfHelios].imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 320)
                    .scaleEffect(showContentGatesOfHelios ? 1.0 : 0.8)
                    .opacity(showContentGatesOfHelios ? 1.0 : 0.0)
                Spacer()
                
                HStack(spacing: 0) {
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            selectedSkinIndexGatesOfHelios = (selectedSkinIndexGatesOfHelios - 1 + skinsGatesOfHelios.count) % skinsGatesOfHelios.count
                        }
                    } content: {
                        Image("btn_leftGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                    }
                    Spacer()
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        gameManagerGatesOfHelios.selectSkinGatesOfHelios(skinsGatesOfHelios[selectedSkinIndexGatesOfHelios])
                    } content: {
                        Image(isSkinSelectedGatesOfHelios() ? "btn_selectedGatesOfHelios" : "btn_selectGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                    }
                    Spacer()
                    ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            selectedSkinIndexGatesOfHelios = (selectedSkinIndexGatesOfHelios + 1) % skinsGatesOfHelios.count
                        }
                    } content: {
                        Image("btn_rightGatesOfHelios")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 60)
                    }
                }
                .padding(.horizontal)
                .opacity(showContentGatesOfHelios ? 1.0 : 0.0)
                .offset(y: showContentGatesOfHelios ? 0 : 20)
            }
        }
        .onAppear {
            if let currentIndex = skinsGatesOfHelios.firstIndex(of: gameManagerGatesOfHelios.selectedSkinGatesOfHelios) {
                selectedSkinIndexGatesOfHelios = currentIndex
            }
            
            withAnimation(.easeOut(duration: 0.8)) {
                showContentGatesOfHelios = true
            }
        }
    }
    
    private func isSkinSelectedGatesOfHelios() -> Bool {
        return gameManagerGatesOfHelios.selectedSkinGatesOfHelios == skinsGatesOfHelios[selectedSkinIndexGatesOfHelios]
    }
}

#Preview {
    SkinsViewGatesOfHelios(gameManagerGatesOfHelios: GameManagerGatesOfHelios())
} 
