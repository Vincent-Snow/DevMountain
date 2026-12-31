//
//  ColorViewController.swift
//  Background
//
//  Created by mac-admin on 2/1/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ColorViewController: UIViewController {

    @IBAction func buttonAction(sender: UIButton) {
    self.view.backgroundColor = UIColor.magentaColor()
    }
    
    @IBAction func buttonAction2(sender: AnyObject) {
    self.view.backgroundColor = UIColor.cyanColor()
    }
   
    @IBAction func buttonAction3(sender: AnyObject) {
    self.view.backgroundColor = UIColor.blackColor()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = UIColor.magentaColor()
        
        print("The view did in fact load")

    }
    
    override func viewWillAppear(animated: Bool) {
       
        print("The view will soon appear")
    }
    
    override func viewDidAppear(animated: Bool) {
        print("the view is here now")
    }
    
    override func viewWillDisappear(animated: Bool) {
        print("the view will disappear")
    }
    
    override func viewDidDisappear(animated: Bool) {
        print("the view did disappear")
    }

}
