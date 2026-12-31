//
//  EntryDetailViewController.swift
//  Journal
//
//  Created by mac-admin on 4/7/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class EntryDetailViewController: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var bodyTextField: UITextView!
    
    var entry: Entry?
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
 
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func textFieldShouldReturn(textField: UITextField) -> Bool {
        
        textField.resignFirstResponder()
        
        return true
    }
    
    @IBAction func saveButtonTapped(sender: AnyObject) {
        if let entry = self.entry {
            entry.title = self.titleTextField.text!
            entry.bodyText = self.bodyTextField.text
            entry.timeStamp = NSDate()
        } else {
            let newEntry = Entry(title: self.titleTextField.text!, bodyText: self.bodyTextField.text, timeStamp: NSDate())
            EntryController.sharedController.addEntry(newEntry)
        }
        
        self.navigationController?.popViewControllerAnimated(true)
    }
    
    func updateWithEntry(entry: Entry) {
        self.entry = entry
        self.titleTextField.text = entry.title
        self.bodyTextField.text = entry.bodyText
    }
    
    @IBAction func clearButtonTapped(sender: AnyObject) {
        titleTextField.text = ""
        bodyTextField.text = ""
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
