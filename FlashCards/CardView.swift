//
//  CardView.swift
//  FlashCards
//
//  Created by Ahmad alali on 09/06/1447 AH.

// CardView.swift
// CardView.swift

import SwiftUI

struct CardView: View {
    let card: Card
    
    var body: some View {
        ZStack {
            let shape = RoundedRectangle(cornerRadius: 15)
            
            if card.isMatched {
                shape.opacity(0) // This makes the card disappear
            } else if card.isFaceUp {
                shape.fill(.white)
                shape.strokeBorder(.orange, lineWidth: 3)
                Text(card.content)
                    .font(.largeTitle)
            } else {
                shape.fill(.orange)
            }
        }
        .rotation3DEffect(
            .degrees(card.isFaceUp ? 0 : 180),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
    }
}
