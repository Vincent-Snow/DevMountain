//
//  ViewController.swift
//  ProgrammaticConstraintsWithAnimation
//
//  Created by mac-admin on 4/20/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    let greenButton = UIButton()
    let blueButton = UIButton()
    let yellowButton = UIButton()
    let redButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupButtons()
        setupHeightAndWidthOfButtons()
        addViewConstraints()
      
    
    }
    
    func addTargets

    func setupButtons() {
        
        greenButton.backgroundColor = .greenColor()
        blueButton.backgroundColor = .blueColor()
        yellowButton.backgroundColor = .yellowColor()
        redButton.backgroundColor = .redColor()
        
        view.addSubview(greenButton)
        view.addSubview(blueButton)
        view.addSubview(yellowButton)
        view.addSubview(redButton)
    }
    
    func setupHeightAndWidthOfButtons() {
        greenButton.translatesAutoresizingMaskIntoConstraints = false
        blueButton.translatesAutoresizingMaskIntoConstraints = false
        yellowButton.translatesAutoresizingMaskIntoConstraints = false
        redButton.translatesAutoresizingMaskIntoConstraints = false
        
        let topButtonConstraints = NSLayoutConstraint(item: greenButton, attribute: .Width, relatedBy: .Equal, toItem: yellowButton, attribute: .Width, multiplier: 1.0, constant: 0)
        let leftButtonConstraints = NSLayoutConstraint(item: greenButton, attribute: .Height, relatedBy: .Equal, toItem: blueButton, attribute: .Height, multiplier: 1.0, constant: 0)
        let bottomButtonConstraints = NSLayoutConstraint(item: blueButton, attribute: .Width, relatedBy: .Equal, toItem: redButton, attribute: .Width, multiplier: 1.0, constant: 0)
        let rightButtonConstraints = NSLayoutConstraint(item: blueButton, attribute: .Height, relatedBy: .Equal, toItem: yellowButton, attribute: .Height, multiplier: 1.0, constant: 0)
        
        view.addConstraints([topButtonConstraints, leftButtonConstraints, bottomButtonConstraints, rightButtonConstraints])
    }
    
    func addViewConstraints() {
        //green button constraints
        let greenTopConstraint = NSLayoutConstraint(item: greenButton, attribute: .Top, relatedBy: .Equal, toItem: view, attribute: .Top, multiplier: 1.0, constant: 0)
        let greenLeadingConstraint = NSLayoutConstraint(item: greenButton, attribute: .Leading, relatedBy: .Equal, toItem: view, attribute: .Leading, multiplier: 1.0, constant: 0)
        
        
        //yellow button constraints
        let yellowTopConstraint = NSLayoutConstraint(item: yellowButton, attribute: .Top, relatedBy: .Equal, toItem: view, attribute: .Top, multiplier: 1.0, constant: 0)
        let yellowTrailingConstraint = NSLayoutConstraint(item: yellowButton, attribute: .Trailing, relatedBy: .Equal, toItem: view, attribute: .Trailing, multiplier: 1.0, constant: 0)
        
        //blue button constraints 
        let blueBottomConstraint = NSLayoutConstraint(item: blueButton, attribute: .Bottom, relatedBy: .Equal, toItem: view, attribute: .Bottom, multiplier: 1.0, constant: 0)
        let blueLeadingConstraint = NSLayoutConstraint(item: blueButton, attribute: .Leading, relatedBy: .Equal, toItem: view, attribute: .Leading, multiplier: 1.0, constant: 0)
        
        //red button constraints 
        let redBottomConstraint = NSLayoutConstraint(item: redButton, attribute: .Bottom, relatedBy: .Equal, toItem: view, attribute: .Bottom, multiplier: 1.0, constant: 0)
        let redTrailingConstraint = NSLayoutConstraint(item: redButton, attribute: .Trailing, relatedBy: .Equal, toItem: view, attribute: .Trailing, multiplier: 1.0, constant: 0)
        
        // setup frame constraint
        let topConstraints = NSLayoutConstraint(item: greenButton, attribute: .Trailing, relatedBy: .Equal, toItem: yellowButton, attribute: .Leading, multiplier: 1.0, constant: 0)
        let leftConstraints = NSLayoutConstraint(item: greenButton, attribute: .Bottom, relatedBy: .Equal, toItem: <#T##AnyObject?#>, attribute: <#T##NSLayoutAttribute#>, multiplier: <#T##CGFloat#>, constant: <#T##CGFloat#>)
        
        view.addConstraints([greenTopConstraint, greenLeadingConstraint, yellowTopConstraint, yellowTrailingConstraint, blueBottomConstraint, blueLeadingConstraint, redBottomConstraint, redTrailingConstraint])
        
    }

}

