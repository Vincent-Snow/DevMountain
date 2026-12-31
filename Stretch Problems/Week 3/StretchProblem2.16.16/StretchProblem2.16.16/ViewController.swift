//
//  ViewController.swift
//  StretchProblem2.16.16
//
//  Created by mac-admin on 2/16/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var myLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    @IBAction func freezeButtonTapped(sender: AnyObject) {
        let myQueue = dispatch_queue_create("identifier", nil)
        dispatch_async(myQueue) { () -> Void in
            self.longRunningThings()
        }
    }
    
    func longRunningThings() {
        NSThread.sleepForTimeInterval(6)
        
        dispatch_async(dispatch_get_main_queue()) { () -> Void in
            let x = Int(arc4random_uniform(10000))
            self.myLabel.text =  String(x)
        }
    }


}

