//
//  ViewController.swift
//  PhotosStretch
//
//  Created by mac-admin on 4/22/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        dispatch_async(dispatch_get_main_queue()) {
            self.getNewPhotos {
                print("cool")
            }
        }
       
        dispatch_async(dispatch_get_main_queue()) { 
            self.uploadPhotos {
                print("tight")
            }
        }
        print("All done")
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func getNewPhotos(completion: () -> Void) {
        let randomNumber = Double(arc4random_uniform(10))
        print("number one \(randomNumber)")
        NSThread.sleepForTimeInterval(randomNumber)
        completion()
    }
    
    func uploadPhotos(completion: () -> Void) {
        let randomNumber = Double(arc4random_uniform(10))
        print("number two \(randomNumber)")
        NSThread.sleepForTimeInterval(randomNumber)
        completion()
        
    }
    
}

