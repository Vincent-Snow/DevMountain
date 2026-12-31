//
//  ViewController.swift
//  Alert
//
//  Created by mac-admin on 2/10/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
//        
//        let alertController = UIAlertController(title: "Alert!", message: "This is an alert.", preferredStyle: .Alert)
//        
//        let destructiveAction = UIAlertAction(title: "Warning!", style: .Destructive) { alert -> Void in
//            print("Something blew up.")
//        }
//        
//        let defaultAction = UIAlertAction(title: "Cancel", style: .Default) {
//            alert -> Void in
//            print("Boring")
//        }
//        
//        let okAction = UIAlertAction(title: "OK", style: .Default) { action -> Void in
//            print("Okey Dokey")
//        }
//        
//        alertController.addAction(destructiveAction)
//        alertController.addAction(defaultAction)
//        alertController.addAction(okAction)
//        
//        
        
    }
    
    override func viewDidAppear(animated: Bool) {
        let alertController = UIAlertController(title: "Three Card Monty", message: "Guess which option has the queen", preferredStyle: .Alert)
        
        let queenAlert = UIAlertController(title: "You found the Queen", message: "Play again?", preferredStyle: .Alert)
        
        let notTheQueenOne = UIAlertAction(title: "Warning!", style: .Default) { alert -> Void in
        
        }
        
        let notTheQueenTwo = UIAlertAction(title: "Cancel", style: .Default) {
            alert -> Void in
            print("Boring")
        }
        
        
        
        let yes = UIAlertAction(title: "yes!", style: .Default) { action -> Void in
            
        }
        
        let no = UIAlertAction(title: "no", style: .Default) { action -> Void in
         print("Game Over")
        }
        
        let theQueen = UIAlertAction(title: "OK", style: .Default) { action -> Void in
            queenAlert.addAction(yes)
            queenAlert.addAction(no)
            self.presentViewController(queenAlert, animated:  true, completion:  nil)
            threeCardMonte()
        }
        
        func threeCardMonte() {
            
        alertController.addAction(notTheQueenOne)
        alertController.addAction(notTheQueenTwo)
        alertController.addAction(theQueen)
            
        }
        
        threeCardMonte()
        self.presentViewController(alertController, animated: true, completion: nil)
        
    }
            
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}

