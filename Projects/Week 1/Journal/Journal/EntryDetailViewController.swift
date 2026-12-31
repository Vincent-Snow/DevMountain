//
//  EntryDetailViewController.swift
//  Journal
//
//  Created by mac-admin on 2/4/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import UIKit

class EntryDetailViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var bodyTextField: UITextView!

    @IBAction func clearButton(sender: AnyObject) {
        titleTextField.text = ""
        bodyTextField.text = ""
        
    }
    
    @IBAction func saveButton(sender: AnyObject) {
        if let entry = self.entry { bodyTextField.text = entry.bodyText
        titleTextField.text = entry.title
        } else {
    
        let newEntry = Entry(title: titleTextField.text!, bodyText: bodyTextField.text!, timeStamp: NSDate())
            EntryController.sharedinstance.addEntry(newEntry)
        
        self.navigationController?.popToRootViewControllerAnimated(true)
        }
    }
    
    var entry: Entry?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        if let entry = entry {
            updateWithEntry(entry)
        }

    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func textFieldShouldReturn(textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func updateWithEntry(entry: Entry) {
        self.entry = entry
        self.titleTextField.text = entry.title
        self.bodyTextField.text = entry.bodyText
    }
}
