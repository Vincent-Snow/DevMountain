//
//  SearchResults.swift
//  iTunesSearch
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

struct SearchResult {
    
    private let titleKey = "trackName"
    private let categoryKey = "primaryGenreName"
    private let artistKey = "artistName"
    
    let title: String
    let category: String
    let artist: String
    
    init?(dictionary: [String: AnyObject]) {
        
        guard let title = dictionary[titleKey] as? String,
              let category = dictionary[categoryKey] as? String,
              let artist = dictionary[artistKey] as? String else {
        
                return nil
            
        }
        self.title = title
        self.category = category
        self.artist = artist
        
    }
}