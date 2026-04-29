//
//  SettingsView.swift
//  FlashCards
//
//  Created by Ahmad alali on 09/06/1447 AH.
//// GameView.swift
// SettingsView.swift

import SwiftUI

struct SettingsView: View {
    @ObservedObject var game: EmojiMatchingGame
    @Binding var selectedTab: Int

    var body: some View {
        NavigationView {
            List {
                Section("Select Game Theme") {
                    Picker("Theme", selection: $game.currentThemeName) {
                        ForEach(game.emojiThemes.keys.sorted(), id: \.self) { themeName in
                            Text(themeName).tag(themeName)
                        }
                    }
                    .pickerStyle(.inline)
                    
                    Button("Start New Game with \(game.currentThemeName)") {
                        game.applyTheme(name: game.currentThemeName)
                        selectedTab = 0 // Switch to the Play View
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .listRowBackground(Color.green.opacity(0.8))
                    .foregroundColor(.white)
                }
            }
            .navigationTitle("Game Options ⚙️")
        }
    }
}
