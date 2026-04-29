//
//  ContentView.swift
//  FlashCards
//
//  Created by Ahmad alali on 09/06/1447 AH.

import SwiftUI

struct ContentView: View {
    @StateObject var game = EmojiMatchingGame()
    
    @State private var selectedTab: Int = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            // --- 1. PLAY PAGE (Index 0) ---
            NavigationView {
                
                GameView(game: game, selectedTab: $selectedTab)
            }
            .tabItem {
                Label("Play", systemImage: "puzzlepiece.extension")
            }
            .tag(0)

            // --- 2. OPTIONS PAGE (Index 1) ---
            SettingsView(game: game, selectedTab: $selectedTab)
                .tabItem {
                    Label("Options", systemImage: "gearshape")
                }
                .tag(1)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
