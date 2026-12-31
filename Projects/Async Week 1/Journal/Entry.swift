//
//  Entry.swift
//  Journal
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Entry: Equatable {
    
    let kTitle = "title"
    let kBodyText = "bodyText"
    let kTimeStamp = "timeStamp"
    
    var title: String
    var bodyText: String
    var timeStamp: NSDate
    
    var dictionaryCopy: [String: AnyObject] {
       
        return [kTitle: title, kBodyText: bodyText, kTimeStamp : timeStamp]
        
    }
    
    init(title: String, bodyText: String, timeStamp: NSDate) {
            self.title = title
            self.bodyText = bodyText
            self.timeStamp = timeStamp
    }
    
    init?(entryDict: [String: AnyObject]) {
        guard let title = entryDict["title"] as? String,
               bodyText = entryDict["bodyText"] as? String,
            timeStamp = entryDict["timeStamp"] as? NSDate else {
                return nil
        }
            self.title = title
            self.bodyText = bodyText
            self.timeStamp = timeStamp
        
    }
    
    
}

func ==(lhs: Entry, rhs: Entry) -> Bool {
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}