import SwiftUI

struct CoordinatorViewGatesOfHelios: View {
    @StateObject private var gameManagerGatesOfHelios = GameManagerGatesOfHelios()
    
    var body: some View {
        ZStack {
           Image("bg_mianGatesOfHelios")
                .resizable()
                .ignoresSafeArea(.all)
            switch gameManagerGatesOfHelios.currentStateGatesOfHelios {
            case .loadingGatesOfHelios:
                LoadingViewGatesOfHelios()
                
            case .onboardingGatesOfHelios:
                OnboardingViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .mainMenuGatesOfHelios:
                MainMenuViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .gameModeSelectionGatesOfHelios:
                GameModeSelectionViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .gameplayGatesOfHelios:
                GameplayViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .pauseGatesOfHelios:
                PauseViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .gameOverGatesOfHelios:
                GameOverViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .settingsGatesOfHelios:
                SettingsViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                
            case .skinsGatesOfHelios:
                SkinsViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
            }
        }
        .preferredColorScheme(.dark)
        .statusBarHidden()
    }
}

#Preview {
    CoordinatorViewGatesOfHelios()
}
