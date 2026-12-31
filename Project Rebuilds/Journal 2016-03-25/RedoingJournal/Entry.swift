//
//  Entry.swift
//  RedoingJournal
//
//  Created by mac-admin on 3/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry: Equatable {
    var title: String
    var bodyText: String
    var dateStamp: NSDate
    
    init(title: String, bodyText: String, dateStamp: NSDate = NSDate()) {
        self.title = title
        self.bodyText = bodyText
        self.dateStamp = dateStamp
    }
}

func ==(lhs: Entry, rhs: Entry) -> Bool {
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}