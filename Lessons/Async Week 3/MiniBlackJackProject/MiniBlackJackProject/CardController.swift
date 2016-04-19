//
//  CardController.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class CardControlller {
    
    static let url = "http://deckofcardsapi.com/api/deck/new/draw/?count="
    static func drawCard(numberOfCards: Int, completion: (cards: [Card]) -> Void) {
        let urlWithNumberOfCards = "\(url)\(numberOfCards)"
        NetworkController.dataAtURL(urlWithNumberOfCards) { (success, data) in
            guard let data = data,
            json = NetworkController.serializeDataAsJson(data),
            arrayOfCards = json["cards"] as? [[String: AnyObject]]
                where success else {
                    completion(cards: [])
                    return
            }
            let card = arrayOfCards.flatMap { Card(dictionary: $0)}
            completion(cards: card)
        }
    }
    
}