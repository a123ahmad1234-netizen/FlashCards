
import SwiftUI

struct GameView: View {
    @ObservedObject var game: EmojiMatchingGame
    // 1. ADD BINDING: This receives the current tab selection from ContentView
    @Binding var selectedTab: Int

    var body: some View {
        VStack {
            GameHeaderView(game: game)
            
            // Text adjusts based on game state
            Text(statusText)
                .foregroundColor(game.isGameActive ? .primary : .red)
                .padding(.bottom, 5)

            GameGridView(game: game)
            
            Spacer()
        }
        .padding(.vertical)
        .navigationTitle("Play Match 🃏")
        .navigationBarTitleDisplayMode(.inline)
        // --- Present modal when game is over ---
        .sheet(isPresented: $game.isGameOver) {
            // 2. PASS BINDING DOWN: Pass the ability to control the tab to the modal
            GameEndView(game: game, selectedTab: $selectedTab)
        }
        // ---------------------------------------------
    }
    
    var statusText: String {
        if game.isGameOver {
            let matchedCount = game.cards.filter { $0.isMatched }.count
            // Check if all cards were matched (Win) or if mismatches hit the limit (Loss)
            if matchedCount == game.cards.count {
                return "You WIN! 🎉"
            } else {
                return "Game Over! Try again. 😞"
            }
        } else {
            return game.isGameActive ? "Tap to match! 🧠" : "Previewing cards... 👀"
        }
    }
}

// --- EXTRACTED SUBVIEWS ---

private struct GameHeaderView: View {
    @ObservedObject var game: EmojiMatchingGame

    var body: some View {
        VStack(spacing: 4) {
            HStack {
                Text("Theme: **\(game.currentThemeName)**")
                Spacer()
                Text("Current Score: **\(game.score)**")
            }
            .font(.title3)
            
            // --- Mismatch Display ---
            HStack {
                Text("Mismatches: **\(game.mismatches)** / 8")
                    .foregroundColor(game.mismatches >= 6 ? .red : .orange)
                Spacer()
            }
            .font(.caption)
        }
        .padding(.horizontal)
    }
}

private struct GameGridView: View {
    @ObservedObject var game: EmojiMatchingGame
    let columns = [GridItem(.adaptive(minimum: 70))]

    var body: some View {
        LazyVGrid(columns: columns) {
            ForEach(game.cards) { card in
                CardView(card: card)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            game.choose(card)
                        }
                    }
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(.orange)
        .padding(.horizontal)
    }
}

// --- VIEW FOR THE WIN/LOSS MODAL with Dual Buttons ---
struct GameEndView: View {
    @ObservedObject var game: EmojiMatchingGame
    @Binding var selectedTab: Int // 3. RECEIVE BINDING
    
    var isWin: Bool {
        game.cards.allSatisfy { $0.isMatched }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: isWin ? "trophy.fill" : "xmark.octagon.fill")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(isWin ? .yellow : .red)
            
            Text(isWin ? "YOU WIN!" : "GAME OVER!")
                .font(.largeTitle)
                .fontWeight(.heavy)
                .foregroundColor(isWin ? .green : .red)
            
            Text("Final Score: \(game.score)")
                .font(.title)
                .fontWeight(.bold)
            
            Text(isWin ? "You matched all the cards perfectly!" : "You reached the limit of 8 mismatches.")
                .font(.headline)
                .multilineTextAlignment(.center)
            
            HStack(spacing: 15) {
                // BUTTON 1: RESTART CURRENT THEME
                Button("Play Again") {
                    game.isGameOver = false // Dismiss modal
                    game.applyTheme(name: game.currentThemeName) // Restart game with current theme
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(10)
                
                // BUTTON 2: SWITCH TO OPTIONS PAGE (New functionality)
                Button("New Theme") {
                    game.isGameOver = false // Dismiss modal
                    selectedTab = 1 // 4. ACTION: Switch to the Options tab
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
        }
        .padding(40)
        .background(Color(.systemGray6))
        .cornerRadius(20)
        .presentationDetents([.medium])
    }
}

