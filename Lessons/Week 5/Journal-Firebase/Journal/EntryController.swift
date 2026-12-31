//
//  EntryController.swift
//  Journal
//
//  Created by Caleb Hicks on 10/1/15.
//  Copyright © 2015 DevMountain. All rights reserved.
//

import Foundation

public let EntriesUpdatedNotification = "EntriesUpdatedNotification"

class EntryController {
    
    private let entriesKey = "entries"
    
    static let sharedController = EntryController()
    
    var entries: [Entry] {
        didSet {
            let nc = NSNotificationCenter.defaultCenter()
            nc.postNotificationName(EntriesUpdatedNotification, object: self)
        }
    }
    
    init() {
        
        self.entries = []
        
      //  self.loadFromPersistentStorage()
    }
    
    func addEntry(entry: Entry) {
        
        entries.append(entry)
        
       // self.saveToPersistentStorage()
    }
    
    func removeEntry(entry: Entry) {
        
        if let entryIndex = entries.indexOf(entry) {
            entries.removeAtIndex(entryIndex)
            
        }
    }
    
    func mockData() -> [Song]{
        let song1 = Song(name: "Fat Lip", playCount: 0, artist: "Sum 41" , album: "All Killer, No Filler", trackURI: "spotify:track:4KacUpvbA3Mfo05gttTjhN")
        let song2 = Song(name: "In Too Deep", playCount: 0, artist: "Sum 41", album:"All Killer, No Filler", trackURI: "spotify:track:1HNE2PX70ztbEl6MLxrpNL")
        let song3 = Song(name: "Ocean Avenue", playCount: 0, artist:"Yellowcard", album: "Ocean Avenue", trackURI: "spotify:track:23oxJmDc1V9uLUSmN2LIvx")
        let song4 = Song(name: "Nerve", playCount: 0, artist:"The Story So Far", album: "The Story So Far", trackURI: "spotify:track:1DlT3Udf11689ezYr6R8aA")
        let song5 = Song(name: "The Things I Can't Change", playCount: 0, artist: "The Story So Far", album:  "The Story So Far", trackURI: "spotify:track:0a96MZrTDKwvl1MTYvDP3o")
        return [song1, song2, song3, song4, song5]
    }
    
//    func loadFromPersistentStorage() {
//        
//            let entriesRef = FirebaseController.entryBase
//        entriesRef.observeEventType(.Value, withBlock: { (snap) -> Void in
//            print("entries: \(snap.value)")
//            if let entryDictionaries = snap.value as? [Dictionary<String, AnyObject>] {
//                self.entries = entryDictionaries.map({Entry(dictionary: $0)!})
//            }
//        })
//    }
//    
//    func saveToPersistentStorage() {
//        
//        let entryDictionaries = self.entries.map({$0.dictionaryCopy()})
//
//        FirebaseController.entryBase.setValue(entryDictionaries)
//    }
    
}

class Song {
    
    var name: String
    var playCount: Int
    var artist: String
    var album: String
    var albumArtwork: String?
    var songURL: String?
    var imageURL: String?
    var trackURI: String
    
    init(name: String, playCount: Int, artist: String, album: String, albumArtwork: String? = "", songURL: String? = "", imageURL: String? = "", trackURI: String) {
        self.name = name
        self.playCount = playCount
        self.artist = artist
        self.album = album
        self.albumArtwork = albumArtwork
        self.songURL = songURL
        self.imageURL = imageURL
        self.trackURI = trackURI
    }
}