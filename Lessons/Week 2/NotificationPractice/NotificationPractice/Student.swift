//
//  Student.swift
//  NotificationPractice
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Student {
    
    init() {
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "goToClass", name: BellNotificationNames.kFirstBell, object: nil)
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "getOnBus", name: BellNotificationNames.kLastBell, object: nil)
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "lunchBreak", name: BellNotificationNames.kLunchBell, object: nil)
    }
    
    @objc func goToClass() {
        print("Time to Learn!")
    }
    
    @objc func getOnBus() {
        print("I'm on a bus! vroom!")
    }
    
    @objc func lunchBreak() {
        print("heck yeah")
    }
}
