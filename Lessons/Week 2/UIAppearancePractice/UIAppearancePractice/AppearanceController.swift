//
//  File.swift
//  UIAppearancePractice
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import UIKit


class AppearanceController {

    
    static func initializeAppearanceDefaults() {
        UINavigationBar.appearance().barTintColor = UIColor.sunsetRedColor()
        
        UIToolbar.appearance().barTintColor = UIColor.sunsetYellowColor()
        UISegmentedControl.appearance().tintColor = UIColor.sunsetOrangeColor()
    }
}