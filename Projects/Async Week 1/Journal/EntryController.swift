//
//  EntryController.swift
//  Journal
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class EntryController {
    let entriesKey = "entries"
    
    static var sharedController = EntryController()
    var entries: [Entry]
    
    init() {
        self.entries = []
        self.loadFromPersistentStorage()
    }
    
    func addEntry(entry: Entry) {
        entries.append(entry)
        self.saveToPersistentStorage()
    }
    
    func removeEntry(entry: Entry) {
        if let index = entries.indexOf(entry) {
            entries.removeAtIndex(index)
        }
    }
    
    func saveToPersistentStorage() {
//       let entriesDictionaryFromNSUserDefaults = NSUserDefaults.standardUserDefaults().objectForKey(entriesKey) as? [[String: AnyObject]]
        var entriesDictionaryArray: [[String: AnyObject]] = []
        for entry in entries {
            let entryDictionary = entry.dictionaryCopy
            entriesDictionaryArray.append(entryDictionary)
        }
        NSUserDefaults.standardUserDefaults().setObject(entriesDictionaryArray, forKey: entriesKey)
    }
    
    func loadFromPersistentStorage() {
        if let entryDictionaryArray = NSUserDefaults.standardUserDefaults().objectForKey(entriesKey) as? [[String: AnyObject]] {
        
        var entryArray: [Entry] = []
            for entryDictionary in entryDictionaryArray {
                if let entry = Entry(entryDict: entryDictionary) {
                    entryArray.append(entry)
                }
            }
        
        }
    }
    
    
}