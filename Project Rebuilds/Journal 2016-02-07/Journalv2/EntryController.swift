//
//  EntryController.swift
//  Journalv2
//
//  Created by mac-admin on 2/7/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class EntryController {
    
    static let sharedInstance = EntryController()
    
    var entries: [Entry]
    
    init() {
        
    }
    
    func addEntry(entry: Entry) {
        entries.append(entry)
        
    }
    
    func removeEntry(entry: Entry) {
        
        if let entryIndex = entries.indexOf(entry) {
            entries.removeAtIndex(entryIndex)
        }
    }
    
}


