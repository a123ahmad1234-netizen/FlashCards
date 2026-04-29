
import Foundation
import SwiftUI

class EmojiMatchingGame: ObservableObject {
    @Published var cards: [Card] = []
    @Published var score: Int = 0
    @Published var isGameActive: Bool = false
    
    // ---  WIN/LOSS PROPERTIES ---
    @Published var mismatches: Int = 0
    @Published var isGameOver: Bool = false
    private let MAX_MISMATCHES = 8 // Game ends if this limit is reached
    // -------------------------------
    
    let emojiThemes: [String: [String]] = [
        "Fruits 🍎": ["🍎", "🥝", "🍉", "🍇", "🍋", "🍒"],
        "Animals 🐶": ["🐶", "🐱", "🐰", "🐻", "🐼", "🦊"],
        "Sports ⚽️": ["⚽️", "🏀", "🏈", "🎾", "⚾️", "🏐"],
        "Vehicles 🚗": ["🚗", "🚌", "🚎", "🚜", "🚛", "🛵"]
    ]
    
    @Published var currentThemeName: String = "Fruits 🍎"
    
    private var indexOfOneAndOnlyFaceUpCard: Int? {
        get { cards.indices.filter { cards[$0].isFaceUp }.oneAndOnly }
        set {
            cards.indices.forEach { index in
                if !cards[index].isMatched {
                    cards[index].isFaceUp = (index == newValue)
                }
            }
        }
    }

    init() {
        applyTheme(name: currentThemeName)
    }

    func applyTheme(name: String) {
        currentThemeName = name
        let selectedEmojis = emojiThemes[name] ?? emojiThemes["Fruits 🍎"]!
        
        setupGame(with: selectedEmojis)
    }

    func setupGame(with emojis: [String]) {
        var newCards = [Card]()
        for emoji in emojis {
            newCards.append(Card(content: emoji, isFaceUp: true))
            newCards.append(Card(content: emoji, isFaceUp: true))
        }
        
        cards = newCards.shuffled()
        score = 0
        mismatches = 0 // Reset mismatches
        isGameOver = false // Reset game state
        isGameActive = false
        
        // 3-SECOND PREVIEW DELAY
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 0.5)) {
                self.cards.indices.forEach { index in
                    self.cards[index].isFaceUp = false
                }
                self.isGameActive = true
            }
        }
    }
    
    func choose(_ card: Card) {
        if !isGameActive || isGameOver { return } // Prevent interaction if game is over
        
        if let chosenIndex = cards.firstIndex(where: { $0.id == card.id }),
           !cards[chosenIndex].isFaceUp,
           !cards[chosenIndex].isMatched {
            
            if let potentialMatchIndex = indexOfOneAndOnlyFaceUpCard {
                
                cards[chosenIndex].isFaceUp = true

                if cards[chosenIndex].content == cards[potentialMatchIndex].content {
                    
                    // Match Found: Cards disappear and score increases
                    withAnimation(.easeInOut) {
                        cards[chosenIndex].isMatched = true
                        cards[potentialMatchIndex].isMatched = true
                        score += 20
                        
                        cards[potentialMatchIndex].isFaceUp = false
                        indexOfOneAndOnlyFaceUpCard = nil
                    }
                    
                    // Check for win immediately after a match
                    checkForWinLoss()
                    
                } else {
                    // Mismatch Found: Score reduced & Mismatch count increases
                    score = max(0, score - 5)
                    mismatches += 1 // Increment mismatch counter
                    
                    // Delay to show mismatch before flipping back
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            self.cards[chosenIndex].isFaceUp = false
                            self.cards[potentialMatchIndex].isFaceUp = false
                            self.indexOfOneAndOnlyFaceUpCard = nil
                        }
                        // Check for loss after mismatch if we're not already winning
                        self.checkForWinLoss()
                    }
                }
                
            } else {
                // First card tapped
                cards[chosenIndex].isFaceUp = true
                indexOfOneAndOnlyFaceUpCard = chosenIndex
            }
        }
    }
    
    // --- NEW FUNCTION TO CHECK FOR END GAME ---
    private func checkForWinLoss() {
        let matchedCount = cards.filter { $0.isMatched }.count
        
        if matchedCount == cards.count {
            // WIN CONDITION: All cards matched
            isGameOver = true
            isGameActive = false // Stop further interaction
        } else if mismatches >= MAX_MISMATCHES {
            // LOSE CONDITION: Mismatches limit reached
            isGameOver = true
            isGameActive = false // Stop further interaction
        }
    }
}

extension Array {
    var oneAndOnly: Element? {
        if count == 1 {
            return first
        } else {
            return nil
        }
    }
}
