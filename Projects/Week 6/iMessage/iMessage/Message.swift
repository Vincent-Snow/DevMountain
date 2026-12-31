//
//  Message.swift
//  iMessage
//
//  Created by mac-admin on 3/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Message: FirebaseType {
    
    let kThread = "thread"
    let kText = "text"
    let kSender = "sender"
    
    let text: String
    var sender: User?
    let senderID: String
    let threadID: String
    
    var identifier: String?
    var endpoint: String {
        return "messages"
    }
    
    var jsonValue: [String: AnyObject] {
        return [kThread: threadID, kSender: senderID, kText: text]
    }
    
    init(text: String, senderID: String, threadID: String) {
        self.text = text
        self.senderID = senderID
        self.threadID = threadID
    }
    
    required init?(json: [String : AnyObject], identifier: String) {
        guard let text = json[kText] as? String,
            senderID = json[kSender] as? String,
            threadID = json[kThread] as? String else {
                self.threadID = ""
                self.senderID = ""
                self.text = ""
                return nil
        }
        self.text = text
        self.threadID = threadID
        self.senderID = senderID
    }
    
}