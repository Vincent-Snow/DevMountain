//
//  ViewController.swift
//  Calculator
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    private let HeightKey:NSLayoutAttribute = .Height
    private let WidthKey:NSLayoutAttribute = .Width
    
    private let EqualKey:NSLayoutRelation = .Equal
    
    private let TopKey:NSLayoutAttribute = .Top
    private let BottomKey:NSLayoutAttribute = .Bottom
    private let LeadingKey:NSLayoutAttribute = .Leading
    private let TrailingKey:NSLayoutAttribute = .Trailing
    
    
    let one = UIButton()
    let two = UIButton()
    let three = UIButton()
    let four = UIButton()
    let five = UIButton()
    let six = UIButton()
    let seven = UIButton()
    let eight = UIButton()
    let nine = UIButton()
    let zero = UIButton()
    let times = UIButton()
    let add = UIButton()
    let minus = UIButton()
    let divide = UIButton()
    let clear = UIButton()
    let equals = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupButtons()
        setupAllButtons()
        
        
        
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func setupButtons() {
        one.backgroundColor = .redColor()
        two.backgroundColor = .blueColor()
        three.backgroundColor = .greenColor()
        four.backgroundColor = .orangeColor()
        five.backgroundColor = .yellowColor()
        six.backgroundColor = .brownColor()
        seven.backgroundColor = .purpleColor()
        eight.backgroundColor = . whiteColor()
        nine.backgroundColor = .blackColor()
        zero.backgroundColor = UIColor.cyanColor()
        times.backgroundColor = UIColor.darkGrayColor()
        add.backgroundColor = UIColor.grayColor()
        minus.backgroundColor = UIColor.magentaColor()
        divide.backgroundColor = UIColor.blackColor()
        clear.backgroundColor = .blueColor()
        equals.backgroundColor = .redColor()
        
        view.addSubview(one)
        view.addSubview(two)
        view.addSubview(three)
        view.addSubview(four)
        view.addSubview(five)
        view.addSubview(six)
        view.addSubview(seven)
        view.addSubview(eight)
        view.addSubview(nine)
        view.addSubview(zero)
        view.addSubview(times)
        view.addSubview(add)
        view.addSubview(minus)
        view.addSubview(divide)
        view.addSubview(clear)
        view.addSubview(equals)
    }
    
    func addConstraint(item: AnyObject, attribute1: NSLayoutAttribute, toItem: AnyObject?, attribute2: NSLayoutAttribute) -> NSLayoutConstraint {
        
        let constraint = NSLayoutConstraint(item: item, attribute: attribute1, relatedBy: EqualKey, toItem: toItem, attribute: attribute2, multiplier: 1.0, constant: 0)
        return constraint
    }
    
    func heightAndWidthContraints(button: UIButton, equalHeightButton: UIButton, equalWidthButton: UIButton) {
        
        button.translatesAutoresizingMaskIntoConstraints = false
        
        let widthConstraint = addConstraint(button, attribute1: WidthKey, toItem: equalWidthButton, attribute2: WidthKey)
        let heightConstraint = addConstraint(button, attribute1: HeightKey, toItem: equalHeightButton, attribute2: HeightKey)
        
        
        view.addConstraints([widthConstraint, heightConstraint])
        
    }
    
    func setUpViewConstraintForIndividualButton(button: AnyObject, attribute: NSLayoutAttribute, secondButton: AnyObject) {
        let constraint = addConstraint(button, attribute1: attribute, toItem: secondButton, attribute2: attribute)
        
        view.addConstraint(constraint)
    }
    
    func autoResizeConstraint(button: UIButton) {
        button.translatesAutoresizingMaskIntoConstraints = false
    }
    
    func setupIndividualButton(button: UIButton, heightWidthButton: UIButton, topBottomAttribute: NSLayoutAttribute, leadingTrailingAttribute: NSLayoutAttribute, topBottomButton: AnyObject, leadingTrailingButton: AnyObject) {
        
        autoResizeConstraint(button)
        heightAndWidthContraints(button, equalHeightButton: heightWidthButton, equalWidthButton: heightWidthButton)
        setUpViewConstraintForIndividualButton(button, attribute: topBottomAttribute, secondButton: topBottomButton)
        setUpViewConstraintForIndividualButton(button, attribute: leadingTrailingAttribute, secondButton: leadingTrailingButton)
    }
    
    func setupAllButtons() {
        setupIndividualButton(one, heightWidthButton: two, topBottomAttribute: TopKey, leadingTrailingAttribute: LeadingKey, topBottomButton: view, leadingTrailingButton: view)
        setupIndividualButton(two, heightWidthButton: three, topBottomAttribute: TopKey, leadingTrailingAttribute: LeadingKey, topBottomButton: view, leadingTrailingButton: one)
        setupIndividualButton(three, heightWidthButton: divide, topBottomAttribute: TopKey, leadingTrailingAttribute: TrailingKey, topBottomButton: view, leadingTrailingButton: divide)
        setupIndividualButton(divide, heightWidthButton: one, topBottomAttribute: TopKey, leadingTrailingAttribute: TrailingKey, topBottomButton: view, leadingTrailingButton: view)
        setupIndividualButton(four, heightWidthButton: one, topBottomAttribute: TopKey, leadingTrailingAttribute: LeadingKey, topBottomButton: one, leadingTrailingButton: view)
        setupIndividualButton(five, heightWidthButton: four, topBottomAttribute: TopKey, leadingTrailingAttribute: LeadingKey, topBottomButton: two, leadingTrailingButton: four)
        setupIndividualButton(six, heightWidthButton: one, topBottomAttribute: TopKey, leadingTrailingAttribute: TrailingKey, topBottomButton: three, leadingTrailingButton: times)
        setupIndividualButton(times, heightWidthButton: one, topBottomAttribute: TopKey, leadingTrailingAttribute: TrailingKey, topBottomButton: divide, leadingTrailingButton: view)
    }
}

