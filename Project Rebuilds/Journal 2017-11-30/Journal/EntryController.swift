//
//  EntryController.swift
//  Journal
//
//  Created by Vincent Snow on 11/30/17.
//  Copyright © 2017 Vincent Snow. All rights reserved.
//

import Foundation

class EntryController {
    
    static let sharedInstance = EntryController()
    
    var entries: [Entry] = []
    
    func addEntryWith(title: String, text: String) {
        let entry = Entry.init(title: title, bodyText: text)
        entries.append(entry)
    }
    
    func remove(entry: Entry) {
        if let index = entries.index(of: entry) {
        entries.remove(at: index)
        }
    }
    
    func update(entry: Entry, title: String, text: String) {
        entry.title = title
        entry.bodyText = text
    }
    
    func encode(entry: Entry) -> String? {
        let encoder = JSONEncoder()
        do {
            let jsonData = try encoder.encode(entry)
            let jsonDataString = String(bytes: jsonData, encoding: .utf8)
            return jsonDataString
        } catch {
            print("You got an error buddy")
            return ""
        }
    }
    
    func decode(jsonEntry: String) {
        
    }
    
    
    
}






//Create a addEntryWith(title: ...) function that takes in a title, and text, creates a new instance of Entry, and adds it //to the entries array

//Create a remove(entry: Entry) function that removes the entry from the entries array

//There is no 'removeObject' function on arrays. You will need to find the index of the object and then remove the object at that index.

//You will face a compiler error because we have not given the Entry class a way to find equal objects. You will resolve the error by implementing the Equatable protocol in the next step.

//Create an update(entry: ...) function that should take in an existing entry as a parameter, as well as the title and text strings to update the entry with

//Create a shared property as a shared instance

//Review the syntax for creating shared instance properties
