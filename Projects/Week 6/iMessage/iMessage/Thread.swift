//
//  Thread.swift
//  iMessage
//
//  Created by mac-admin on 3/8/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Thread: FirebaseType {
    let kThreadName = "threadName"
    let kUsers = "users"
    let kUserIDs = "userIDs"
    
    let threadName: String
    var userIDs: [String] = []
    var users: [User] = []
    var identifier: String?
    var endpoint: String {
        return "thread"
    }
    var jsonValue: [String: AnyObject] {
        return [kThreadName: threadName, kUsers: userIDs]
    }
    
    init(threadName: String, users: [User]) {
        self.threadName = threadName
        self.users = users
        
    }
    
   required init?(json: [String : AnyObject], identifier: String) {
        guard let threadName = json[kThreadName] as? String,
            users = json[kUsers] as? [User],
            userIDs = json[kUserIDs] as? [String] else {
                self.threadName = ""
                self.userIDs = []
                self.users = []
                return nil
        }
    self.threadName = threadName
    self.users = users
    self.userIDs = userIDs
    
    }
    
}
