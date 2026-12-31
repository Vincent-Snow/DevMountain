//
//  NetworkController.swift
//  DeckOfCardsStretch
//
//  Created by mac-admin on 3/29/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import UIKit

class NetworkController {
    
    static func dataAtURL(completion:(data: NSData?) -> Void) {
        
        let url = NSURL(string: "http://deckofcardsapi.com/api/deck/new/")!
        
        let datatask = NSURLSession.sharedSession().dataTaskWithURL(url) { (data, _, error) -> Void in
            
            if let error = error {
                print("error \(error.localizedDescription)")
                
            }
            completion(data: data)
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