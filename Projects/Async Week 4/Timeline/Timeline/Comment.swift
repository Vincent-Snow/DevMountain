//
//  Comments.swift
//  Timeline
//
//  Created by mac-admin on 4/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Comment {
    
    let text: String
    let username: String
    let identifier: String?
    
    init(text: String, username: String, identifier: String?) {
        self.text = text
        self.username = username
        self.identifier = identifier
    }
}