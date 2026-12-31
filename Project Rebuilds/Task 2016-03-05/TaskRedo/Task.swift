//
//  Task.swift
//  TaskRedo
//
//  Created by mac-admin on 3/8/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

@objc(Task)
class Task: NSObject, NSCoding {
    let name: String
    let notes: String?
    let due: NSDate?
    let isComplete: Bool
    
    init(name: String, notes: String? = nil, due: NSDate? = NSDate(), isComplete: Bool = false) {
        self.name = name
        self.notes = notes
        self.due = due
        self.isComplete = isComplete
    }
    
    required init?(coder aDecoder: NSCoder) {
        
    }
    
    func encodeWithCoder(aCoder: NSCoder) {
        <#code#>
    }
}