import SwiftUI
import StoreKit

struct SettingsViewGatesOfHelios: View {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    @State private var showOverlayGatesOfHelios = false
    
    var body: some View {
        ZStack {
            MainMenuViewGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios)
                .blur(radius: showOverlayGatesOfHelios ? 5 : 0)
                .opacity(showOverlayGatesOfHelios ? 0.3 : 1.0)
            
            if showOverlayGatesOfHelios {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                
                ZStack {
                    Image("settings_windowGatesOfHelios")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 393)
                    VStack(spacing: 16) {
                        Spacer()
                        HStack {
                            Image("sound_textGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 14)
                            Spacer()
                            ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                                gameManagerGatesOfHelios.toggleSoundGatesOfHelios()
                            } content: {
                                Image(gameManagerGatesOfHelios.settingsGatesOfHelios.soundEnabled ? "btn_onGatesOfHelios" : "btn_offGatesOfHelios")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 60)
                            }
                        }
                        .frame(width: 204)
                        HStack {
                            Image("vibration_textGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 14)
                            Spacer()
                            ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                                gameManagerGatesOfHelios.toggleVibrationGatesOfHelios()
                            } content: {
                                Image(gameManagerGatesOfHelios.settingsGatesOfHelios.vibrationEnabled ? "btn_onGatesOfHelios" : "btn_offGatesOfHelios")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 60)
                            }
                        }
                        .frame(width: 204)
                        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                                SKStoreReviewController.requestReview(in: windowScene)
                            }
                        } content: {
                            Image("btn_rate_usGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 60)
                        }
                        ButtonWithFeedbackGatesOfHelios(gameManagerGatesOfHelios: gameManagerGatesOfHelios) {
                            gameManagerGatesOfHelios.navigateToGatesOfHelios(.mainMenuGatesOfHelios)
                        } content: {
                            Image("btn_menuGatesOfHelios")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 60)
                        }
                        
                    }
                    .frame(height: 340)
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

struct SettingRowGatesOfHelios: View {
    let title: String
    let isEnabled: Bool
    let action: () -> Void
    
    var body: some View {
        HStack {
            Text(title)
                .font(.custom("Avenir-Black", size: 18))
                .foregroundColor(.white)
            
            Spacer()
            
            Button(action: action) {
                Text(isEnabled ? "ON" : "OFF")
                    .font(.custom("Avenir-Black", size: 16))
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(isEnabled ? Color(red: 0.6, green: 0.8, blue: 0.9) : Color(red: 0.8, green: 0.6, blue: 0.9))
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                    )
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 15)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct SettingsButtonGatesOfHelios: View {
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
    SettingsViewGatesOfHelios(gameManagerGatesOfHelios: GameManagerGatesOfHelios())
} 
