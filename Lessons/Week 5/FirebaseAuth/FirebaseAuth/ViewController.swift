//
//  ViewController.swift
//  FirebaseAuth
//
//  Created by mac-admin on 3/1/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit
import Firebase

class ViewController: UIViewController {
    
    let base = Firebase(url: "fierytimeline.firebaseIO.com")
    
    @IBOutlet weak var signupEmailTextField: UITextField!
    
    @IBOutlet weak var signupPasswordTextField: UITextField!
    
    @IBOutlet weak var signupLabel: UILabel!
    
    @IBOutlet weak var loginEmailTextField: UITextField!
    
    @IBOutlet weak var loginPasswordTextField: UITextField!
    
    @IBOutlet weak var loginLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func signupButtonTapped(sender: AnyObject) {
        if let email = signupEmailTextField.text, password = signupPasswordTextField.text where email.characters.contains("@") && password.characters.count > 5 {
            base.createUser(email, password: password, withValueCompletionBlock: { (error, result) -> Void in
                if let error = error {
                    print("unable to create user due to \(error.localizedDescription)")
                } else {
                    if let uid = result["uid"] {
                        self.signupLabel.text = "account \(uid) successfully created"
                    }
                }
            })
        }
    }
    
    @IBAction func loginButtonTapped(sender: AnyObject) {
        if let email = loginEmailTextField.text, password = loginPasswordTextField.text where email.characters.contains("@") && password.characters.count > 5 {
            base.authUser(email, password: password, withCompletionBlock: { (error, authData) -> Void in
                if let _ = error {
                    print("could not log in")
                } else {
                    self.loginLabel.text = "youre in buddy \(authData.uid)"
                }
            })
        }
    }
    
}
