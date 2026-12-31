//
//  Entry.swift
//  JournalRedone
//
//  Created by mac-admin on 3/13/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry {
    let timestamp: NSDate
    let title: String
    let bodyText: String
    
    init(timestamp: NSDate = , title: String, bodyText: String) {
        self.timestamp = timestamp
        self.title = title
        self.bodyText = bodyText
    }
}