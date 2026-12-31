//
//  Entry.swift
//  Journalv2
//
//  Created by mac-admin on 2/7/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry: Equatable {
    
    let timestamp: String
    let title: String
    let bodyText: String
    
    init(timestamp: String, title: String, bodyText: String) {
        self.timestamp = timestamp
        self.title = title
        self.bodyText = bodyText
        
    }
    
    
    
}

func ==(lhs: Entry, rhs: Entry) -> Bool {
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}