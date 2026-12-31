//
//  NetworkController.swift
//  MovieSearchMiniProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class NetworkController {
    
    static func dataAtURL(url: String, completion: (data: NSData?) -> Void) {
        guard let url = NSURL(string: url) else {
            completion(data: nil)
            return
        }
        let session = NSURLSession.sharedSession()
        let task = session.dataTaskWithURL(url) { (data, _, error) in
            if let error = error {
                print(error.localizedDescription)
                completion(data: nil)
            } else {
                completion(data: data)
            }
        }
        task.resume()
    }
    
    static func serializeDataAsJson(data: NSData) -> [String: AnyObject]? {
        return (try? NSJSONSerialization.JSONObjectWithData(data, options: .AllowFragments)) as? [String: AnyObject]
    }
    
    
    
}