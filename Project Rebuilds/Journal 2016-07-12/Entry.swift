//
//  Entry.swift
//  redoingjournalagain
//
//  Created by mac-admin on 7/12/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry: Equatable {
    
    let bodyText: String
    let title: String
    let timestamp: NSDate
    
    init(bodyText: String, title: String, timestamp: NSDate = NSDate()) {
        self.bodyText = bodyText
        self.title = title
        self.timestamp = timestamp
    }
}

func ==(lhs: Entry, rhs: Entry) -> Bool {
    return lhs == rhs
}