//
//  MovieController.swift
//  DMMovieDatabase
//
//  Created by mac-admin on 2/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class MovieController {
    
    static let kBaseURLString = "https://api.themoviedb.org/3/"
    static let kAPIKey = "YOUR_API_KEY"
    
    static func getMoviesWithSearchTerm(searchTerm: String, completion: (movies: [Movie]) -> Void) {
        
        var movieSearchURLString = MovieController.kBaseURLString + "/search/movie/"
        
        //API_KEY
        movieSearchURLString = movieSearchURLString + "?" + "api_key=" + MovieController.kAPIKey
        
        //QUERY
        movieSearchURLString = movieSearchURLString + "&" + "query=" + searchTerm
        
        if let url = NSURL(string: movieSearchURLString) {
            
            NetworkController.dataAtURL(url, completion: { (data) -> Void in
                
                if let data = data,
                    let jsonAnyObject = try? NSJSONSerialization.JSONObjectWithData(data, options: []),
                    let jsonDictionary = jsonAnyObject as? [String : AnyObject],
                    let resultsArray = jsonDictionary["results"] as? [[String: AnyObject]] {
                        
                        var movies = [Movie]()
                        for resultDictionary in resultsArray {
                            
                            if let movie = Movie(jsonDictionary: resultDictionary) {
                                movies.append(movie)
                            }
                        }
                        
                        completion(movies: movies)
                        
                } else {
                    
                    completion(movies: [])
                }
            })
            
        } else {
            completion(movies: [])
        }
        
    }
}
