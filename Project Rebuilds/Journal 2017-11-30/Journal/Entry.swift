//
//  Entry.swift
//  Journal
//
//  Created by Vincent Snow on 11/30/17.
//  Copyright © 2017 Vincent Snow. All rights reserved.
//

import Foundation

class Entry: Equatable, Codable {
    
    var timeStamp: Date
    var title: String
    var bodyText: String
    
    init(timeStamp: Date = Date(), title: String, bodyText: String) {
        
        self.timeStamp = timeStamp
        self.title = title
        self.bodyText = bodyText
        
    }
    
    static func ==(lhs: Entry, rhs:Entry) -> Bool {
        return
            lhs.bodyText == rhs.bodyText &&
            lhs.timeStamp == rhs.timeStamp &&
            lhs.title == rhs.title
    }
}

