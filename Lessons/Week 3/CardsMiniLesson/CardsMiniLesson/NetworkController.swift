//
//  NetworkController.swift
//  CardsMiniLesson
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import UIKit


class NetworkController {
    
    static func dataAtURL(completion:(returnedData: NSData?) -> Void) {
        
        let url = NSURL(string: "http://deckofcardsapi.com/api/deck/new/draw/?count=1")!
        
        let datatask = NSURLSession.sharedSession().dataTaskWithURL(url) { (data, _, error) -> Void in
            
            if let error = error {
                print("Error with dataTask: \(error.localizedDescription)")
            }
            completion(returnedData: data)
        }
        datatask.resume()
        
    }
    
    static func fetchImageAtURL(imageURLString: String, completion:(image:UIImage?) -> Void) {
        
        if let url =  NSURL(string: imageURLString)  {
            
            NSURLSession.sharedSession().dataTaskWithURL(url, completionHandler: { (data, _, error) -> Void in
                if let error = error {
                    print(error.localizedDescription)
                    completion(image:nil)
                }
                
                if let data = data {
                    let image = UIImage(data: data)
                    completion(image:image)
                }
            })
                .resume()
        } else {
            completion(image: nil)
        }
    }
}




