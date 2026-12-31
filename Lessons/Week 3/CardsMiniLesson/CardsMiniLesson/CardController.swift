//
//  CardController.swift
//  CardsMiniLesson
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class CardController {
    
    static func drawACard(completion:(Card?) -> Void) {
        
        NetworkController.dataAtURL { (returnedData) -> Void in
            guard let data = returnedData else {
                print("No data returned")
                completion(nil)
                return
            }
            
            do {
                let resultsAnyObject = try NSJSONSerialization.JSONObjectWithData(data, options: NSJSONReadingOptions.AllowFragments)
                
                //print out and see results
                if let resultsDictionary = resultsAnyObject as? [String: AnyObject], let cardArray = resultsDictionary["cards"] as? [[String: AnyObject]] {
                    let jsonCard = cardArray[0]
                    let card = Card(jsonDictionary: jsonCard)
                    completion(card)
                } else {
                    completion(nil)
                }
                
            } catch {
                completion(nil)
                return
            }
        }
    }
}
