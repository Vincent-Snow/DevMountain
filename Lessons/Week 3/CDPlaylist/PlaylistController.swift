//
//  PlaylistController.swift
//  CDPlaylist
//
//  Created by mac-admin on 2/15/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData


class PlaylistController {
    
   static let sharedController = PlaylistController()
    
    var myPlaylists: [Playlist]? {
    
    let request = NSFetchRequest(entityName: "Playlist")
    
    let moc = Stack.sharedStack.managedObjectContext
    
    return try? moc.executeFetchRequest(request) as! [Playlist]
    }
    //Create Playlist
    func createPlaylist(name:String) {
        _ = Playlist(name: name)
        saveToPersistentStore()
    }
    
    //Remove Playlist
    func removePlaylist(playlist:Playlist) {
        if let moc = playlist.managedObjectContext {
            moc.deleteObject(playlist)
            saveToPersistentStore()
        }
    }
    
    //Saves Core Data
    func saveToPersistentStore() {
        let moc = Stack.sharedStack.managedObjectContext
        do {
            try moc.save()
        } catch {
            print("Error saving \(error)")
        }
    }
    
    // MARK: - Songs
    func createSong(title: String, artist: String, playlist: Playlist) {
        _ = Song(title: title, artist: artist, playlist: playlist)
        saveToPersistentStore()
    }
    
    func removeSong(song:Song) {
        if let moc = song.managedObjectContext {
            moc.deleteObject(song)
            saveToPersistentStore()
        }
    }
    
    
}

