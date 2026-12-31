//
//  ViewController.swift
//  Kindling
//
//  Created by mac-admin on 2/29/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var myTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let dataRef = FirebaseController.dataRef
        dataRef.observeEventType(.Value, withBlock: { (snap) -> Void in
            guard let text = snap.value as? String else { return }
            self.myTextField.text = text
        })
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func saveButtonTapped(sender: AnyObject) {
        let dataRef = FirebaseController.dataRef
        dataRef.setValue(myTextField.text)
    }

}

