//
//  Alarm.swift
//  Timer
//
//  Created by mac-admin on 2/10/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import UIKit
import Foundation

class Alarm: NSObject {
    static let kNotificationComplete = "NotificationComplete"
    static let kCategoryAlarm = "CategoryAlarm"

    private(set) var alarmDate: NSDate?
    var isArmed: Bool {
        get {
            if alarmDate != nil {
                return true
            } else {
                return false
            }
        }
    }
    
    private var localNotification: UILocalNotification?
    
    func arm(fireDate: NSDate) {
        alarmDate = fireDate
        let alarmNotification = UILocalNotification()
        alarmNotification.fireDate = alarmDate
        alarmNotification.timeZone = NSTimeZone.localTimeZone()
        alarmNotification.alertBody = "Alarm Complete!"
        alarmNotification.category = Alarm.kCategoryAlarm
        
        UIApplication.sharedApplication().scheduleLocalNotification(alarmNotification)
    }
    




func cancel() {
    
    if isArmed {
        alarmDate = nil
        if let localNotification = localNotification {
            UIApplication.sharedApplication().cancelLocalNotification(localNotification)
        }
    }
}

static func alarmComplete() {
    NSNotificationCenter.defaultCenter().postNotificationName(Alarm.kNotificationComplete, object: nil)
}




}