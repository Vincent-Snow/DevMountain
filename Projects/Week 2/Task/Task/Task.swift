//
//  Task.swift
//  Task
//
//  Created by mac-admin on 2/11/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import Foundation

class Task: NSObject, NSCoding {
    
    private let nameKey = "nameKey"
    private let notesKey = "notesKey"
    private let dueKey = "dueKey"
    private let isCompleteKey = "completeKey"
    
    let name: String
    let notes: String?
    let due: String?
    let isComplete: Bool
    
    init(name: String, notes: String?, due: String?, isComplete: Bool) {
        self.name = name
        self.notes = notes
        self.due = due
        self.isComplete = isComplete
    }
    
    @objc required init?(coder aDecoder: NSCoder) {
        guard let name = aDecoder.decodeObjectForKey(nameKey) as? String else {
            self.name = ""
            self.notes = ""
            self.due = ""
            self.isComplete = true
            super.init()
            return nil
        }
        
        self.name = name
        self.notes = aDecoder.decodeObjectForKey(notesKey) as! String
        self.due = aDecoder.decodeObjectForKey(dueKey) as! String
        self.isComplete = aDecoder.decodeObjectForKey(isCompleteKey) as! Bool
        super.init()
        
    }
    
    @objc func encodeWithCoder(aCoder: NSCoder) {
        aCoder.encodeObject(self.name, forKey: nameKey)
        aCoder.encodeObject(self.notes, forKey: notesKey)
        aCoder.encodeObject(self.due, forKey: dueKey)
        aCoder.encodeObject(self.isComplete, forKey: isCompleteKey)
    }
}


func ==(lhs: Task, rhs: Task) -> Bool {
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}