//
//  ViewController.swift
//  RockPaperScissorsStretch
//
//  Created by mac-admin on 4/8/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var winLoseLabel: UILabel!
    @IBOutlet weak var computerChoiceLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBOutlet weak var rockButtonTapped: UIButton!

}

