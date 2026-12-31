//
//  EntryDetailViewController.swift
//  RedoingJournal
//
//  Created by mac-admin on 3/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class EntryDetailViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var bodyTextView: UITextView!
    
    var entry: Entry?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
   
    @IBAction func saveButtonTapped(sender: AnyObject) {
        if let entry = self.entry {
            entry.title = self.titleTextField.text!
            entry.bodyText = self.bodyTextView.text
            entry.dateStamp = NSDate()
        } else {
            let newEntry = Entry(title: self.titleTextField.text!, bodyText: self.bodyTextView.text)
            EntryController.sharedInstance.addEntry(newEntry)
            self.entry = newEntry
        }
    }
    
    @IBAction func clearButtonTapped(sender: AnyObject) {
        
    }
    
    func textFieldShouldReturn(textField: UITextField) -> Bool {
       
        textField.resignFirstResponder()
        
        return true
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}
