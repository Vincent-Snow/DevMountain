//
//  ViewController.swift
//  ProgrammaticAutoLayoutMiniLesson
//
//  Created by mac-admin on 2/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    var myButton = UIButton()
    var titleLabel = UILabel()
    var textField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        createButton()
        createLabel()
        createTextField()
        addConstraints()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func createButton(){
        myButton.setTitle("Submit", forState: UIControlState.Normal)
        myButton.backgroundColor = UIColor.blueColor()
        myButton.layer.cornerRadius = 8
        myButton.layer.borderColor = UIColor.blueColor().CGColor
        myButton.layer.borderWidth = 2
        myButton.addTarget(self, action: "buttonClicked", forControlEvents: UIControlEvents.TouchUpInside)
        
        self.view.addSubview(myButton)
    }
    
    func buttonClicked(){
        titleLabel.text = textField.text
    }
    
    func createLabel(){
        titleLabel.text = "Hello World"
        titleLabel.textAlignment = .Center
        self.view.addSubview(titleLabel)
    }
    
    func createTextField(){
        textField.placeholder = "Your Text Here"
        //textField.placeholder = UIColor.greenColor()
        textField.backgroundColor = UIColor.greenColor()
        self.view.addSubview(textField)
    }
    
    func addConstraints(){
        
        myButton.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        //For Button
        let horizontalConstraint = NSLayoutConstraint(item: myButton, attribute: .CenterX, relatedBy: .Equal, toItem: view, attribute: .CenterX, multiplier: 1.0, constant: 0)
        view.addConstraint(horizontalConstraint)
        
        let verticalConstraint = NSLayoutConstraint(item: myButton, attribute: .CenterY, relatedBy: .Equal, toItem: view, attribute: .CenterY, multiplier: 1.0, constant: 0)
        view.addConstraint(verticalConstraint)
        
        let widthConstraint = NSLayoutConstraint(item: myButton, attribute: .Width , relatedBy: .Equal, toItem: view, attribute: .Width, multiplier: 0.75, constant: 0)
        view.addConstraint(widthConstraint)
        
        let heightConstraint = NSLayoutConstraint(item: myButton, attribute: .Height, relatedBy: .Equal, toItem: nil, attribute: .NotAnAttribute, multiplier: 1.0, constant: 100)
        view.addConstraint(heightConstraint)
        
        //For Label
        let verticalLabelConstraint = NSLayoutConstraint(item: titleLabel, attribute: .CenterY, relatedBy: .Equal, toItem: myButton, attribute: .CenterY, multiplier: 1.0, constant: -100)
        view.addConstraint(verticalLabelConstraint)
        
        let horizontalLabelConstraint = NSLayoutConstraint(item: titleLabel, attribute: .CenterX, relatedBy: .Equal, toItem: myButton, attribute: .CenterX, multiplier: 1.0, constant: 0)
        view.addConstraint(horizontalLabelConstraint)
        
        let labelHeight = NSLayoutConstraint(item: titleLabel, attribute: .Height, relatedBy: .Equal, toItem: nil, attribute: .NotAnAttribute, multiplier: 1.0, constant: 50)
        view.addConstraint(labelHeight)
        
        let labelWidth = NSLayoutConstraint(item: titleLabel, attribute: .Width, relatedBy: .Equal, toItem: view , attribute: .Width, multiplier: 0.75 , constant: 0)
        view.addConstraint(labelWidth)
        
        //For Text Field
        let vertTextFieldConstraint = NSLayoutConstraint(item: textField, attribute: .CenterY, relatedBy: .Equal, toItem: view, attribute: .CenterY, multiplier: 1.0, constant: 100)
        view.addConstraint(vertTextFieldConstraint)
        
        let horizTextFieldConstraint = NSLayoutConstraint(item: textField, attribute: .CenterX, relatedBy: .Equal, toItem: view, attribute: .CenterX, multiplier: 1.0, constant: 0)
        view.addConstraint(horizTextFieldConstraint)
        
        let textFieldHeight = NSLayoutConstraint(item: textField, attribute: .Height, relatedBy: .Equal, toItem: nil, attribute: .NotAnAttribute, multiplier: 1.0, constant: 100)
        view.addConstraint(textFieldHeight)
        
        let textFieldWidth  = NSLayoutConstraint(item: textField, attribute: .Width, relatedBy: .Equal, toItem: view, attribute: .Width, multiplier: 0.75, constant: 0)
        view.addConstraint(textFieldWidth)
        
    }

}

