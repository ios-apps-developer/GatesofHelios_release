import Foundation
import SwiftUI
import AVFoundation
import AudioToolbox

class GameManagerGatesOfHelios: ObservableObject {
    @Published var currentStateGatesOfHelios: GameStateGatesOfHelios = .loadingGatesOfHelios
    @Published var gameSessionGatesOfHelios = GameSessionGatesOfHelios()
    @Published var settingsGatesOfHelios = GameSettingsGatesOfHelios()
    @Published var isLoadingGatesOfHelios = true
    @Published var showCardsGatesOfHelios = false
    @Published var selectedSkinGatesOfHelios: CardSkinGatesOfHelios = .circle1GatesOfHelios
    
    private var audioPlayerGatesOfHelios: AVAudioPlayer?
    private var loadingTimerGatesOfHelios: Timer?
    
    init() {
        loadSettingsGatesOfHelios()
        startLoadingScreenGatesOfHelios()
    }
    
    func startLoadingScreenGatesOfHelios() {
        isLoadingGatesOfHelios = true
        currentStateGatesOfHelios = .loadingGatesOfHelios
        
        let loadingTime = Double.random(in: 2.99...5.99)
        
        loadingTimerGatesOfHelios = Timer.scheduledTimer(withTimeInterval: loadingTime, repeats: false) { _ in
            DispatchQueue.main.async {
                self.isLoadingGatesOfHelios = false
                self.checkInitialStateGatesOfHelios()
            }
        }
    }
    
    private func checkInitialStateGatesOfHelios() {
        if settingsGatesOfHelios.hasCompletedOnboarding {
            currentStateGatesOfHelios = .mainMenuGatesOfHelios
        } else {
            currentStateGatesOfHelios = .onboardingGatesOfHelios
        }
    }
    
    func navigateToGatesOfHelios(_ state: GameStateGatesOfHelios) {
        withAnimation(.easeInOut(duration: 0.5)) {
            currentStateGatesOfHelios = state
        }
    }
    
    func startNewGameGatesOfHelios(mode: GameModeGatesOfHelios) {
        gameSessionGatesOfHelios.gameMode = mode
        gameSessionGatesOfHelios.initializeGameGatesOfHelios()
        navigateToGatesOfHelios(.gameplayGatesOfHelios)
        
        showCardsGatesOfHelios = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            withAnimation(.easeInOut(duration: 1.0)) {
                self.showCardsGatesOfHelios = false
            }
        }
    }
    
    func pauseGameGatesOfHelios() {
        navigateToGatesOfHelios(.pauseGatesOfHelios)
    }
    
    func resumeGameGatesOfHelios() {
        navigateToGatesOfHelios(.gameplayGatesOfHelios)
    }
    
    func endGameGatesOfHelios() {
        navigateToGatesOfHelios(.gameOverGatesOfHelios)
    }
    
    func revealOracleStoneGatesOfHelios() {
        guard gameSessionGatesOfHelios.waitingForColorGeneration else { return }
        
        _ = gameSessionGatesOfHelios.revealRandomColorGatesOfHelios()
        playSoundGatesOfHelios("color_reveal")
        triggerVibrationGatesOfHelios()
    }
    
    func selectCardGatesOfHelios(at index: Int) {
        let isCorrect = gameSessionGatesOfHelios.selectCardGatesOfHelios(at: index)
        
        if isCorrect {
            playSoundGatesOfHelios("correct_match")
            triggerVibrationGatesOfHelios()
            
            if gameSessionGatesOfHelios.isGameOver {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    self.endGameGatesOfHelios()
                }
            }
        } else {
            playSoundGatesOfHelios("wrong_match")
            triggerVibrationGatesOfHelios()
        }
    }
    
    func toggleSoundGatesOfHelios() {
        settingsGatesOfHelios.soundEnabled.toggle()
        saveSettingsGatesOfHelios()
    }
    
    func toggleVibrationGatesOfHelios() {
        settingsGatesOfHelios.vibrationEnabled.toggle()
        saveSettingsGatesOfHelios()
    }
    
    func selectSkinGatesOfHelios(_ skin: CardSkinGatesOfHelios) {
        selectedSkinGatesOfHelios = skin
        settingsGatesOfHelios.selectedSkin = skin
        saveSettingsGatesOfHelios()
    }
    
    func completeOnboardingGatesOfHelios() {
        settingsGatesOfHelios.hasCompletedOnboarding = true
        saveSettingsGatesOfHelios()
        navigateToGatesOfHelios(.mainMenuGatesOfHelios)
    }
    
    private func playSoundGatesOfHelios(_ soundName: String) {
        guard settingsGatesOfHelios.soundEnabled else { return }
        
        guard let path = Bundle.main.path(forResource: soundName, ofType: "wav") else {
            AudioServicesPlaySystemSound(1104)
            return
        }
        
        let url = URL(fileURLWithPath: path)
        
        do {
            audioPlayerGatesOfHelios = try AVAudioPlayer(contentsOf: url)
            audioPlayerGatesOfHelios?.play()
        } catch {
            AudioServicesPlaySystemSound(1104)
        }
    }
    
    func playButtonSoundGatesOfHelios() {
        playSoundGatesOfHelios("tapGatesOfHelios")
    }
    
    func triggerButtonVibrationGatesOfHelios() {
        triggerVibrationGatesOfHelios()
    }
    
    private func triggerVibrationGatesOfHelios() {
        guard settingsGatesOfHelios.vibrationEnabled else { return }
        
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.impactOccurred()
    }
    
    private func saveSettingsGatesOfHelios() {
        UserDefaults.standard.set(settingsGatesOfHelios.soundEnabled, forKey: "soundEnabledGatesOfHelios")
        UserDefaults.standard.set(settingsGatesOfHelios.vibrationEnabled, forKey: "vibrationEnabledGatesOfHelios")
        UserDefaults.standard.set(settingsGatesOfHelios.selectedSkin.rawValue, forKey: "selectedSkinGatesOfHelios")
        UserDefaults.standard.set(settingsGatesOfHelios.hasCompletedOnboarding, forKey: "hasCompletedOnboardingGatesOfHelios")
    }
    
    private func loadSettingsGatesOfHelios() {
        let isFirstLaunch = !UserDefaults.standard.bool(forKey: "hasLaunchedBeforeGatesOfHelios")
        
        if isFirstLaunch {
            settingsGatesOfHelios.soundEnabled = true
            settingsGatesOfHelios.vibrationEnabled = true
            settingsGatesOfHelios.hasCompletedOnboarding = false
            
            UserDefaults.standard.set(true, forKey: "hasLaunchedBeforeGatesOfHelios")
            saveSettingsGatesOfHelios()
        } else {
            settingsGatesOfHelios.soundEnabled = UserDefaults.standard.bool(forKey: "soundEnabledGatesOfHelios")
            settingsGatesOfHelios.vibrationEnabled = UserDefaults.standard.bool(forKey: "vibrationEnabledGatesOfHelios")
            settingsGatesOfHelios.hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboardingGatesOfHelios")
        }
        
        if let skinRawValue = UserDefaults.standard.string(forKey: "selectedSkinGatesOfHelios"),
           let skin = CardSkinGatesOfHelios(rawValue: skinRawValue) {
            settingsGatesOfHelios.selectedSkin = skin
            selectedSkinGatesOfHelios = skin
        }
    }
} 
