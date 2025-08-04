import Foundation
import SwiftUI

enum GameStateGatesOfHelios {
    case loadingGatesOfHelios
    case onboardingGatesOfHelios
    case mainMenuGatesOfHelios
    case gameModeSelectionGatesOfHelios
    case gameplayGatesOfHelios
    case pauseGatesOfHelios
    case gameOverGatesOfHelios
    case settingsGatesOfHelios
    case skinsGatesOfHelios
}

enum GameModeGatesOfHelios {
    case aiGatesOfHelios
    case twoPlayerGatesOfHelios
}

enum CardColorGatesOfHelios: CaseIterable {
    case redGatesOfHelios
    case blueGatesOfHelios
    case greenGatesOfHelios
    case yellowGatesOfHelios
    case purpleGatesOfHelios
    
    var color: Color {
        switch self {
        case .redGatesOfHelios: return .red
        case .blueGatesOfHelios: return .blue
        case .greenGatesOfHelios: return .green
        case .yellowGatesOfHelios: return .yellow
        case .purpleGatesOfHelios: return .purple
        }
    }
    
    var imageName: String {
        switch self {
        case .redGatesOfHelios: return "circle_redGatesOfHelios"
        case .blueGatesOfHelios: return "circle_blueGatesOfHelios"
        case .greenGatesOfHelios: return "circle_greenGatesOfHelios"
        case .yellowGatesOfHelios: return "circle_yellowGatesOfHelios"
        case .purpleGatesOfHelios: return "circle_purpleGatesOfHelios"
        }
    }
    
    var name: String {
        switch self {
        case .redGatesOfHelios: return "Red"
        case .blueGatesOfHelios: return "Blue"
        case .greenGatesOfHelios: return "Green"
        case .yellowGatesOfHelios: return "Yellow"
        case .purpleGatesOfHelios: return "Purple"
        }
    }
}

enum CardSkinGatesOfHelios: String, CaseIterable {
    case circle1GatesOfHelios = "circle1"
    case circle2GatesOfHelios = "circle2"
    case circle3GatesOfHelios = "circle3"
    case circle4GatesOfHelios = "circle4"
    case circle5GatesOfHelios = "circle5"
    case circle6GatesOfHelios = "circle6"
    
    var displayName: String {
        switch self {
        case .circle1GatesOfHelios: return "Circle 1"
        case .circle2GatesOfHelios: return "Circle 2"
        case .circle3GatesOfHelios: return "Circle 3"
        case .circle4GatesOfHelios: return "Circle 4"
        case .circle5GatesOfHelios: return "Circle 5"
        case .circle6GatesOfHelios: return "Circle 6"
        }
    }
    
    var imageName: String {
        return "\(self.rawValue)GatesOfHelios"
    }
}

struct CardGatesOfHelios: Identifiable, Equatable {
    let id = UUID()
    let color: CardColorGatesOfHelios
    var isRevealed: Bool = false
    var isMatched: Bool = false
    var position: Int
    
    static func == (lhs: CardGatesOfHelios, rhs: CardGatesOfHelios) -> Bool {
        lhs.id == rhs.id
    }
}

struct PlayerGatesOfHelios {
    let id: Int
    var score: Int = 0
    var isCurrentTurn: Bool = false
    var name: String {
        return "Player \(id)"
    }
}

struct GameSettingsGatesOfHelios {
    var soundEnabled: Bool = true
    var vibrationEnabled: Bool = true
    var selectedSkin: CardSkinGatesOfHelios = .circle1GatesOfHelios
    var hasCompletedOnboarding: Bool = false
}

struct GameSessionGatesOfHelios {
    var cards: [CardGatesOfHelios] = []
    var players: [PlayerGatesOfHelios] = []
    var currentPlayerIndex: Int = 0
    var gameMode: GameModeGatesOfHelios = .aiGatesOfHelios
    var revealedColor: CardColorGatesOfHelios?
    var isGameOver: Bool = false
    var winner: PlayerGatesOfHelios?
    var totalScore: Int = 0
    var waitingForColorGeneration: Bool = true
    
    mutating func initializeGameGatesOfHelios() {
        var newCards: [CardGatesOfHelios] = []
        let colors = CardColorGatesOfHelios.allCases
        
        for (index, color) in colors.enumerated() {
            newCards.append(CardGatesOfHelios(color: color, position: index))
        }
        
        for i in 5..<9 {
            let randomColor = colors.randomElement() ?? .redGatesOfHelios
            newCards.append(CardGatesOfHelios(color: randomColor, position: i))
        }
        
        cards = newCards.shuffled()
        
        players = [
            PlayerGatesOfHelios(id: 1, isCurrentTurn: true),
            PlayerGatesOfHelios(id: 2, isCurrentTurn: false)
        ]
        
        currentPlayerIndex = 0
        isGameOver = false
        winner = nil
        totalScore = 0
        revealedColor = nil
        waitingForColorGeneration = true
    }
    
    mutating func revealRandomColorGatesOfHelios() -> CardColorGatesOfHelios {
        guard waitingForColorGeneration else { return revealedColor ?? .redGatesOfHelios }
        
        let availableColors = cards.filter { !$0.isMatched }.map { $0.color }
        let randomColor = availableColors.randomElement() ?? CardColorGatesOfHelios.redGatesOfHelios
        revealedColor = randomColor
        waitingForColorGeneration = false
        return randomColor
    }
    
    mutating func selectCardGatesOfHelios(at index: Int) -> Bool {
        guard !waitingForColorGeneration, 
              let targetColor = revealedColor,
              index < cards.count, 
              !cards[index].isMatched else { return false }
        
        let card = cards[index]
        let isCorrect = card.color == targetColor
        
        if isCorrect {
            cards[index].isMatched = true
            players[currentPlayerIndex].score += 1
            totalScore += 1
            waitingForColorGeneration = true
            revealedColor = nil
            checkGameOverConditionGatesOfHelios()
        } else {
            switchPlayerTurnGatesOfHelios()
        }
        
        return isCorrect
    }
    
    private mutating func switchPlayerTurnGatesOfHelios() {
        players[currentPlayerIndex].isCurrentTurn = false
        currentPlayerIndex = 1 - currentPlayerIndex
        players[currentPlayerIndex].isCurrentTurn = true
        waitingForColorGeneration = true
        revealedColor = nil
    }
    
    private mutating func checkGameOverConditionGatesOfHelios() {
        let remainingCards = cards.filter { !$0.isMatched }.count
        let currentScore = players[currentPlayerIndex].score
        let opponentScore = players[1 - currentPlayerIndex].score
        let maxPossibleOpponentScore = opponentScore + remainingCards
        if remainingCards == 0 || currentScore > maxPossibleOpponentScore {
            isGameOver = true
            winner = players[currentPlayerIndex].score > players[1 - currentPlayerIndex].score ? 
                players[currentPlayerIndex] : players[1 - currentPlayerIndex]
        }
    }
} 
