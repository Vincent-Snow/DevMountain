//
//  ViewController.swift
//  SimplePersistence
//
//  Created by mac-admin on 2/5/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var textField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        // check nsuserdefaults for saved text
        
        let savedText = NSUserDefaults.standardUserDefaults().objectForKey("savedText")
        
        // if there is saved text, set that text to the textfields value
        
        if let text = savedText as? String {
            textField.text = text
        }
    }

    @IBAction func saveTextButtonTapped(sender: AnyObject) {
        
        // capture text from text field value
        
        let capturedText = textField.text
        
        //save text to nsuserdefaults
        
        NSUserDefaults.standardUserDefaults().setObject(capturedText, forKey: "savedText")

        
        
    }
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }


}

