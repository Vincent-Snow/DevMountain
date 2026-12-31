//
//  EntryController.swift
//  JournalPractice
//
//  Created by mac-admin on 3/2/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class EntryController {
    
    static var sharedController = EntryController()
    
    var entries: [Entry] = []
    
    func addEntry(entry: Entry) {
        entries.append(entry)
    }
    
    func removeEntry(entry: Entry) {
        if let index = entries.indexOf(entry) {
        entries.removeAtIndex(index)
        }
        
    }
}