//
//  ViewController.swift
//  StretchProblem2.26.16
//
//  Created by mac-admin on 2/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tunnel = dispatch_group_create()
        
        dispatch_group_enter(tunnel)
       dispatch_async(dispatch_queue_create("queue1", nil)) { () -> Void in
        self.getNewPhotos { () -> Void in
            print("All done")
            dispatch_group_leave(tunnel)
            }
        }
       
        dispatch_group_enter(tunnel)
        dispatch_async(dispatch_queue_create("queue2", nil)) { () -> Void in
            self.uploadPhotos { () -> Void in
                print("all done")
                dispatch_group_leave(tunnel)
            }
        }
        
        dispatch_group_notify(tunnel, dispatch_get_main_queue(), { () -> Void in
            print("totally done")
        })
        
        
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    func getNewPhotos(completion:() -> Void) {
    
        let rn = Double(arc4random_uniform(10) + 1)
        print(rn)
        NSThread.sleepForTimeInterval(rn)
        completion()
        
    }
    
    func uploadPhotos(completion:() -> Void) {
        
        let rn = Double(arc4random_uniform(10) + 1)
        print(rn)
        NSThread.sleepForTimeInterval(rn)
        completion()
        
    }
}

