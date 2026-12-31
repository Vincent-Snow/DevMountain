//
//  Card.swift
//  CardsMiniLesson
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation


class Card {
    
    private let kValue = "value"
    private let kSuit = "suit"
    private let kImage = "image"
    
    var value: String
    var suit: String
    var imageURLString: String
    
    // Take in JSON ~> spit out card
    init(jsonDictionary:[String: AnyObject]) {
        
        guard let value = jsonDictionary[kValue] as? String,
              let suit = jsonDictionary[kSuit] as? String,
            let imageURLString = jsonDictionary[kImage] as? String else {
                
                self.value = ""
                self.suit = ""
                self.imageURLString = ""
                return
        }
        self.value = value
        self.suit = suit
        self.imageURLString = imageURLString
        
    }
    
    
}