//
//  DetailViewControllerOne.swift
//  StretchProblem2.9.16
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class DetailViewControllerOne: UIViewController {
    @IBOutlet weak var labelOne: UILabel!
    var labelStringOne: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let labelStringOne = labelStringOne {
            labelOne.text = "\(labelStringOne)"
        } 

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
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
