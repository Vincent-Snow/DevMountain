//
//  Entry.swift
//  JournalPractice
//
//  Created by mac-admin on 3/2/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry: Equatable {
    
    var title: String
    var bodyText: String
    var timeStamp: NSDate
    
    init(title: String, bodyText: String, timeStamp: NSDate) {
        self.title = title
        self.bodyText = title
        self.timeStamp = timeStamp
        
    }
}

func ==(lhs: Entry, rhs: Entry) -> Bool {
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}