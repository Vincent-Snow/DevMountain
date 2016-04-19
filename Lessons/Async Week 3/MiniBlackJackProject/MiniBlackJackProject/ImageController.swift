//
//  ImageController.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import UIKit

class ImageController {
    
    static func imageForURL(url: String, completion: (image: UIImage?) -> Void) {
        NetworkController.dataAtURL(url) { (success, data) in
            guard let data = data else {completion(image: nil); return}
            let image = UIImage(data: data)
            dispatch_async(dispatch_get_main_queue(), { 
                completion(image: image)
            })
            
        }
    }
    
}