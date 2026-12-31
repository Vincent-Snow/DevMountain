//
//  ViewController.swift
//  StretchProblem2.9.16
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var textFieldOne: UITextField!
    @IBOutlet weak var textFieldTwo: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        if segue.identifier == "viewTextFieldOne" {
            if let detailViewControllerOne = segue.destinationViewController as? DetailViewControllerOne {
                detailViewControllerOne.labelStringOne = textFieldOne.text
            }
            
        } else if segue.identifier == "viewTextFieldTwo" {
            if let detailViewControllerTwo = segue.destinationViewController as? DetailViewControllerTwo {
            detailViewControllerTwo.labelStringTwo = textFieldTwo.text
            }
        }
    }

}

