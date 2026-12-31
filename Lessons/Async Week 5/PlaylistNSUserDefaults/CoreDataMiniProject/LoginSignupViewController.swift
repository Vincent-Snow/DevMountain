//
//  LoginSignupViewController.swift
//  PlaylistNSUserDefaults
//
//  Created by mac-admin on 5/2/16.
//  Copyright © 2016 Jordan Nelson. All rights reserved.
//

import UIKit

class LoginSignupViewController: UIViewController {
   
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func loginButtonTapped(sender: AnyObject) {
        UserController.authorizeUser(emailTextField.text ?? "", password: passwordTextField.text ?? "") { (user) in
            if let _ = user {
                self.performSegueWithIdentifier("toListView", sender: nil)
            } else {
                self.presentInvalidLoginAlert()
            }
        }
    }

    @IBAction func signupButtonTapped(sender: AnyObject) {
        UserController.createUser(usernameTextField.text ?? "", email: emailTextField.text ?? "", password: passwordTextField.text ?? "") { (user) in
            if let _ = user {
                self.performSegueWithIdentifier("toListView", sender: nil)
            } else {
                self.presentInvalidLoginAlert()
            }
        }
    }
    
    func presentInvalidLoginAlert() {
        let alert = UIAlertController(title: "Invalid Login", message: "Please try logging in again", preferredStyle: .Alert)
        let action = UIAlertAction(title: "Okay", style: .Cancel, handler: nil)
        alert.addAction(action)
        presentViewController(alert, animated: true, completion: nil)
    }
    
    func presentInvalidCreationAlert() {
        let alert = UIAlertController(title: "Invalid User Creation", message: "Please try a different email, password, or username", preferredStyle: .Alert)
        let action = UIAlertAction(title: "Okay", style: .Cancel, handler: nil)
        alert.addAction(action)
        presentViewController(alert, animated: true, completion: nil)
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
