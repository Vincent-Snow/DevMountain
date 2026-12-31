//
//  Users.swift
//  iMessage
//
//  Created by mac-admin on 3/8/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class User: FirebaseType {
    let kUsername = "username"
    let kThreads = "threads"
    
    let username: String
    let threads: [Thread] = []
    let threadsID: [String] = []
    var identifier: String?
    var endpoint: String {
        return "users"
    }
    
    var jsonValue: [String: AnyObject] {
        return [kUsername: username, kThreads: threadsID]
    }
    
    init(username: String) {
        self.username = username
    }
    
    required init?(json: [String : AnyObject], identifier: String) {
        guard let username = json[kUsername] as? String else {
            self.username = ""
            return nil
        }
        self.identifier = identifier
        self.username = username
    }
    
}
