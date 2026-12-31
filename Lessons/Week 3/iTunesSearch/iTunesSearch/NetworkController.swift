//
//  NetworkController.swift
//  iTunesSearch
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class NetworkController {
    
    static func fetchJSONAtURL(url: NSURL, completion:(json: [String: AnyObject]?) -> Void) {
        
        let session = NSURLSession.sharedSession()
        
        let task = session.dataTaskWithURL(url) { (data, response, error) -> Void in
            
            // do stuff once you get the response
            
            let jsonData = try? NSJSONSerialization.JSONObjectWithData(data!, options: []) as? [String: AnyObject]
            
            completion(json: jsonData!)
        }
        
        task.resume()
    
    }
}
