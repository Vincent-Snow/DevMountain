//
//  MovieController.swift
//  MovieSearchMiniProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

protocol MovieControllerDelegate: class  {
    func nowPlayingMoviesChanged()
}

class MovieController {
    
    let APIKey = "YOUR_API_KEY"
    let baseURL = "https://api.themoviedb.org/3/movie/now_playing?api_key="
    
    static let sharedInstance = MovieController()
    
    var nowPlayingMovies: [Movie] = [] {
        didSet {
            delegate?.nowPlayingMoviesChanged()
        }
    }
    
    init() {
        fetchAllMovies { (success) in
            print(self.nowPlayingMovies)
        }
    }
    
    weak var delegate: MovieControllerDelegate?
    
    func fetchAllMovies(completion:(success: Bool) -> Void) {
        let nowPlayingFullURL = "\(baseURL)\(APIKey)"
        NetworkController.dataAtURL(nowPlayingFullURL) { (data) in
            guard let data = data,
                json = NetworkController.serializeDataAsJson(data),
                results = json["results"] as? [[String:AnyObject]] else {completion(success: false); return}
            dispatch_async(dispatch_get_main_queue(), {
                self.nowPlayingMovies = results.flatMap{Movie(dictionary: $0)}
                completion(success: true)
            })
        }
        
    }
    
    func searchMovies(searchTerm: String, completion:(movies: [Movie])-> Void) {
        let modifiedSearch = searchTerm.stringByReplacingOccurrencesOfString(" ", withString: "+")
        let url = "https://api.themoviedb.org/3/search/movie?query=\(modifiedSearch)&api_key=\(APIKey)"
        NetworkController.dataAtURL(url) { (data) in
            guard let data = data,
                json = NetworkController.serializeDataAsJson(data),
                results = json["results"] as? [[String:AnyObject]] else {completion(movies: []); return}
            dispatch_async(dispatch_get_main_queue(), {
                let movies = results.flatMap{Movie(dictionary: $0)}
                completion(movies: movies)
            })
        }
    }
}