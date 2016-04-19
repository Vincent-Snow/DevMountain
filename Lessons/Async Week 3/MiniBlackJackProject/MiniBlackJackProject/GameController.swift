//
//  GameController.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class GameController {
    
    enum Winner {
        case Player
        case Computer
        case Tie
    }
    
    static func playGame(completion: (winner: Winner, playerCard: Card, computerCard: Card) -> Void) {
        CardControlller.drawCard(2) { (cards) in
            guard cards.count == 2 else {print("ERROR"); return}
            let playerCard = cards[0]
            let computerCard = cards[1]
            if playerCard.intValue > computerCard.intValue {
                completion(winner: .Player, playerCard: playerCard, computerCard: computerCard)
            } else if playerCard.intValue < computerCard.intValue {
                completion(winner: .Computer, playerCard: playerCard, computerCard: computerCard)
            } else {
                completion(winner: .Tie , playerCard: playerCard, computerCard: computerCard)
            }
        }
    }
}