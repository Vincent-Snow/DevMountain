//
//  EntryDetailViewController.swift
//  Journal
//
//  Created by Vincent Snow on 1/17/18.
//  Copyright © 2018 Vincent Snow. All rights reserved.
//

import UIKit

class EntryDetailViewController: UIViewController, UITextFieldDelegate {

    var entryController = EntryController.sharedInstance
    
    @IBAction func clearButtonClicked(_ sender: Any) {
        bodyTextField.text = ""
        titleTextField.text = ""
    }
    
    @IBAction func saveButtonTapped(_ sender: Any) {
        if entry == nil {
            
            entryController.addEntryWith(title:titleTextField.text, text: bodyTextField.text)
        } else {
            
        }
    }
    
    @IBOutlet weak var bodyTextField: UITextView!
    @IBOutlet weak var titleTextField: UITextField!
    
    var entry: Entry?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return resignFirstResponder()
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}
/*Add a UIBarButtonItem to the UINavigationBar as a Save System Item and add an IBAction to the class file called saveButtonTapped (You may need to add a segue from EntryListTableViewController to see a UINavigationBar on the detail view, and a UINavigationItem to add the UIBarButtonItem to the UINavigationBar, this will be covered in the next section)
 In the saveButtonTapped IBAction, check if the optional entry property holds an entry, if so, call the update(entry: ...) function in the EntryController to update the properties of the entry. If not, call the add(entry: Entry) function on the EntryController. After adding a new entry, or updating the existing entry, dismiss the current view.
 Add an updateViews() function that checks if the optional entry property holds an entry. If it does, implement the function to update all view elements that reflect details about the model object entry (in this case, the titleTextField and bodyTextView)
 Update the viewDidLoad() function to call updateViews()
 */
