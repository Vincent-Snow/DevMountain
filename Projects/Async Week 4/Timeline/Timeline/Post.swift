//
//  Post.swift
//  Timeline
//
//  Created by mac-admin on 4/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Post {
    
    let imageEndpoint: String
    let caption: String?
    let username: String
    let comments: [Comment]
    let likes: [Like]
    var identifier: String?
    
    init(imageEndpoint: String, caption: String, username: String, comments: [Comment], likes: [Like]) {
        self.imageEndpoint = imageEndpoint
        self.caption = caption
        self.username = username
        self.comments = comments
        self.likes = likes
    }

    
    
    
}