//
//  EntryController.swift
//  redoingjournalagain
//
//  Created by mac-admin on 7/12/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class EntryController {
    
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