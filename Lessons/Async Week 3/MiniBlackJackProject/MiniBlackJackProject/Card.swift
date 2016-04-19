//
//  Card.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Card {
    
    private let kValue = "value"
    private let kSuit = "suit"
    private let kImageEndpoint = "image"
    
    let value: String
    let suit: String
    let imageEndpoint: String
    var intValue: Int {
        switch value {
        case "KING":
            return 13
        case "QUEEN":
            return 12
        case "JACK":
            return 11
        case "ACE":
            return 14
        default:
            return Int(value)!
        }
    }

    init(value: String, suit: String, imageEndpoint: String) {
        self.value = value
        self.suit = suit
        self.imageEndpoint = imageEndpoint
        
    }
    
    init?(dictionary: [String: AnyObject]) {
        guard let value = dictionary[kValue] as? String,
            suit = dictionary[kSuit] as? String,
            imageEndpoint = dictionary[kImageEndpoint] as? String else {return nil}
        self.value = value
        self.suit = suit
        self.imageEndpoint = imageEndpoint
        
    }
}