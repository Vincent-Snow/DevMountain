//
//  AddStudentViewController.swift
//  ModelAndControllerMini
//
//  Created by mac-admin on 2/4/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class AddStudentViewController: UIViewController {
   
    @IBOutlet weak var firstNameTextField: UITextField!
    @IBOutlet weak var lastNameTextField: UITextField!
    @IBOutlet weak var ageTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func saveButtonPressed(sender: AnyObject) {
        
        let student = Student(firstName: firstNameTextField.text!, lastName: lastNameTextField.text!, age: ageTextField.text!)
        
        StudentController.sharedInstance.addStudent(student)
        
        self.navigationController?.popToRootViewControllerAnimated(true)
        print(student.firstName)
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


















