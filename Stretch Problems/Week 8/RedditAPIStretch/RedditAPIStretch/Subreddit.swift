//
//  Subreddit.swift
//  RedditAPIStretch
//
//  Created by mac-admin on 3/28/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

struct Subreddit {
    private let kTitle = "title"
    
    var title: String = ""
    
    
    init?(jsonDictionary: [String: AnyObject]) {
        guard let title = jsonDictionary[kTitle] as? String else { return nil }
       
        self.title = title
        
    }
    
}