import SwiftUI

struct ButtonWithFeedbackGatesOfHelios<Content: View>: View {
    let action: () -> Void
    let content: () -> Content
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    
    init(gameManagerGatesOfHelios: GameManagerGatesOfHelios, action: @escaping () -> Void, @ViewBuilder content: @escaping () -> Content) {
        self.gameManagerGatesOfHelios = gameManagerGatesOfHelios
        self.action = action
        self.content = content
    }
    
    var body: some View {
        Button {
            gameManagerGatesOfHelios.playButtonSoundGatesOfHelios()
            gameManagerGatesOfHelios.triggerButtonVibrationGatesOfHelios()
            action()
        } label: {
            content()
        }
    }
}

struct FeedbackButtonStyle: ButtonStyle {
    @ObservedObject var gameManagerGatesOfHelios: GameManagerGatesOfHelios
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
            .onTapGesture {
                gameManagerGatesOfHelios.playButtonSoundGatesOfHelios()
                gameManagerGatesOfHelios.triggerButtonVibrationGatesOfHelios()
            }
    }
}
