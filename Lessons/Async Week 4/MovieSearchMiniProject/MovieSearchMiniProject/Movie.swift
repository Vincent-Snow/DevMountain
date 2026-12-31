//
//  Movie.swift
//  MovieSearchMiniProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Movie {
    
    private let kTitle = "title"
    private let kImageEndPoint = "poster_path"
    
    let title: String
    let imageEndPoint: String
    
    init(title: String, imageEndPoint: String) {
        self.title = title
        self.imageEndPoint = imageEndPoint
    }
    
    init?(dictionary: [String: AnyObject]) {
        guard let title = dictionary[kTitle] as? String,
            imageEndPoint = dictionary[kImageEndPoint] as? String else {return nil}
        
        self.title = title
        self.imageEndPoint = imageEndPoint
    }
}