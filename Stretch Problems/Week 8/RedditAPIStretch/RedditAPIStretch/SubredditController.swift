//
//  SubredditController.swift
//  RedditAPIStretch
//
//  Created by mac-admin on 3/28/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class SubredditController {
    
    static let kBaseURLString = "https://reddit.com/"
    static let kAPIKey = ""
    
    static func getSubredditWithSearchTerm(searchTerm: String, completion: (subreddit: [Subreddit]) -> Void) {
        
        var subredditSearchURLString = self.kBaseURLString + "r/"
        
        //
        
        //QUERY
        subredditSearchURLString = subredditSearchURLString + searchTerm + ".json"
        
        if let url = NSURL(string: subredditSearchURLString) {
          
            NetworkController.dataAtURL(url, completion: { (data) in
                if let data = data, 
            })
        }
        
    }
    
    
}