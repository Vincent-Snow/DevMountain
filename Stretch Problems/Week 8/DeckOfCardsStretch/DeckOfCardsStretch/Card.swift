//
//  Card.swift
//  DeckOfCardsStretch
//
//  Created by mac-admin on 3/29/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class Card {
    
    private let kValue = "value"
    private let kImage = "image"
    
    var value: String
    var imageURLString: String
    let suit: 
    
    init(jsonDictionary:[String: AnyObject]) {
        guard let value = jsonDictionary[kValue] as? String,
              let imageURLString = jsonDictionary[kImage] as? String else {
            
                self.value = ""
                self.imageURLString = ""
                return
        }
         self.value = value
         self.imageURLString = imageURLString
    }
}
