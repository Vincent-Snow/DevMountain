//
//  ViewController.swift
//  LocalNotif
//
//  Created by mac-admin on 2/10/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func notifyMe(sender: AnyObject) {
        let notif = UILocalNotification()
        notif.alertBody = "Body: You've been notified"
        notif.alertTitle = "Title: I'm the title!"
        notif.fireDate = NSDate().dateByAddingTimeInterval(5)
        
        UIApplication.sharedApplication().scheduleLocalNotification(notif)
    }

}

