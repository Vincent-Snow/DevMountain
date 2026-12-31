//
//  Teacher.swift
//  NotificationPractice
//
//  Created by mac-admin on 2/9/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Teacher: NSObject {
    
    override init() {
        
        super.init()
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "takeRoll", name: BellNotificationNames.kFirstBell, object: nil)
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "recordGrades", name: BellNotificationNames.kLastBell, object: nil)
        NSNotificationCenter.defaultCenter().addObserver(self, selector: "lunchTime", name: BellNotificationNames.kLunchBell, object:  nil)
    }
    
    
    func takeRoll() {
        print("Take Roll")
    }
    
    func recordGrades() {
        print("Record Grades")
    }
    
    func lunchTime() {
        print("im sick of students")
    }
}