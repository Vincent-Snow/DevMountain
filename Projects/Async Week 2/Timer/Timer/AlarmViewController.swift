//
//  AlarmViewController.swift
//  Timer
//
//  Created by mac-admin on 4/12/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class AlarmViewController: UIViewController {
    
    @IBOutlet weak var alarmDatePicker: UIDatePicker!
    @IBOutlet weak var setCancelAlarmButton: UIButton!
    @IBOutlet weak var dateSetLabel: UILabel!
    @IBOutlet weak var alarmIsSetLabel: UILabel!
    
    let alarm = Alarm()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    
    @IBAction func setCancelAlarmButtonTapped(sender: AnyObject) {
        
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
