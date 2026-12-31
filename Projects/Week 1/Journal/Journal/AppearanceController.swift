//
//  AppearanceController.swift
//  Journal
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import Foundation
import UIKit

class AppearanceController {
    
    static func initializeAppearanceDefaults() {
        UITableViewCell.appearance().backgroundColor = UIColor.sunsetRedColor()
        UINavigationBar.appearance().barTintColor = UIColor.sunsetYellowColor()
        UITextField.appearance().textColor = UIColor.sunsetOrangeColor()
        
        
        
    }
    
}
