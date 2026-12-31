//
//  Alarm.swift
//  Timer
//
//  Created by mac-admin on 4/12/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class Alarm: NSObject {
    
    static let localNotificationCategoryAlarm = "localNotificationCategoryAlarm"
    static let notificationCompleted = "notificationCompleted"
    
    private var localNotification: UILocalNotification?
    
    private(set) var alarmDate: NSDate?
    var isArmed: Bool? {
        if alarmDate != nil {
            return true
        } else {
            return false
        }
    }
    
    func arm(fireDate: NSDate) {
        alarmDate = fireDate
        let alarmNotification = UILocalNotification()
        alarmNotification.alertBody = "Alarm!!!"
        alarmNotification.fireDate = alarmDate
        alarmNotification.alertTitle = "Alarm is going off"
        localNotification = alarmNotification
        UIApplication.sharedApplication().scheduleLocalNotification(alarmNotification)
    }
    
    func cancel() {
        if isArmed != nil {
            alarmDate = nil
            if let localNotification = localNotification {
                UIApplication.sharedApplication().cancelLocalNotification(localNotification)
            }
        }
    }

    static func alarmComplete() {
        NSNotificationCenter.defaultCenter().postNotificationName(notificationCompleted, object: nil)
    }
    
}
