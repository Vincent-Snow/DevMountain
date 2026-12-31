//
//  User.swift
//  Timeline
//
//  Created by mac-admin on 4/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class User {
    
    let username: String
    let email: String
    let bio: String?
    let identifier: String?
    let imageEndPoint: String?
    let posts: [Post]
    
    init(username: String, email: String, bio: String? = "", posts: [Post], uid: String) {
        self.username = username
        self.email = email
        self.bio = bio
        self.posts = posts
        self.identifier = uid
    }
    
    
}