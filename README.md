# FlashCards

A SwiftUI emoji memory-matching game. Cards are shown face-up for a 3-second preview, then flipped over for the player to find pairs.

## Features
- Tap cards to flip and match pairs of emoji
- Score tracking: +20 per match, -5 per mismatch (floored at 0)
- 3-second preview at the start of each round
- Lose condition after 8 mismatches; win condition when all pairs are matched
- Theme picker on the Options tab: Fruits, Animals, Sports, Vehicles
- Two-tab layout (`Play` / `Options`) using `TabView`

This is a small SwiftUI learning project.

## Tech
SwiftUI - iOS - Swift 5 - `ObservableObject` state

## Run
Open `FlashCards.xcodeproj` in Xcode and run on the iOS simulator.
