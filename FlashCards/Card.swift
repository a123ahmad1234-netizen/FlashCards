//
//  Card.swift
//  FlashCards
//
//  Created by Ahmad alali on 09/06/1447 AH.
//


import Foundation

struct Card: Identifiable {
    let id = UUID()
    let content: String
    var isFaceUp: Bool = false
    var isMatched: Bool = false
}
