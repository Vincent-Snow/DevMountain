//
//  ViewController.swift
//  ReminderChallenge
//
//  Created by mac-admin on 2/10/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var reminderText: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "localNotificationFired", name: "Notification", object: nil)
    }
    

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func scheduleReminder(sender: AnyObject) {
        let reminder = UILocalNotification()
        reminder.alertBody = reminderText.text
        reminder.fireDate = NSDate().dateByAddingTimeInterval(5)
        
        UIApplication.sharedApplication().scheduleLocalNotification(reminder)
      }

    func localNotificationFired() {
        
        let alertController = UIAlertController(title: "Reminder", message: reminderText.text, preferredStyle: .Alert)
        let alertAction = UIAlertAction(title: "Dismiss", style: .Default, handler: nil)
        alertController.addAction(alertAction)
        presentViewController(alertController, animated: true, completion: nil)
    }
    
}

