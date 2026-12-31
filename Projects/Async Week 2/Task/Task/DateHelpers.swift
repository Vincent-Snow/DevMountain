//
//  DateHelpers.swift
//  Task
//
//  Created by mac-admin on 4/14/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

extension NSDate {
    func stringValue() -> String {
        let formatter = NSDateFormatter()
        formatter.dateStyle = .MediumStyle
        
        return formatter.stringFromDate(self)
    }
    
}