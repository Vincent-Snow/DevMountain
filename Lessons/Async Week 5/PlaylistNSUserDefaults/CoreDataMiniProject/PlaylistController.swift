//
//  PlaylistController.swift
//  CoreDataMiniProject
//
//  Created by Jordan Nelson on 2/13/16.
//  Copyright © 2016 Jordan Nelson. All rights reserved.
//

import Foundation
import CoreData

protocol PlaylistControllerDelegate: class {
    func updateUI()
}

class PlaylistController {
    
    private let kPlaylists = "playlists"
    
    static let sharedController = PlaylistController()
    
    var myPlaylists: [Playlist] = []
    weak var delegate: PlaylistControllerDelegate?
    
    init() {
        observePlaylists { (playlists) in
            self.myPlaylists = playlists
            self.delegate?.updateUI()
        }
    }
    
    
    func createPlaylist(name: String) {
        var playlist = Playlist(name: name)
        playlist.save()
    }
    
    // TEACHING NOTE: - deletes playlist from managed object context, after which you need to save to persistent store to make permanent
    func removePlaylist(playlist: Playlist) {
        if let index = myPlaylists.indexOf(playlist) {
            myPlaylists.removeAtIndex(index)
        }
        playlist.delete()
    }

    func removeSongFromPlaylist(song: Song, playlist: Playlist) {
        if let index = playlist.songs.indexOf(song) {
            playlist.songs.removeAtIndex(index)
        }
        song.delete()
        
    }
    
    func addSongToPlaylist(title: String, artist: String, playlist:Playlist) {
        var song = Song(title: title, artist: artist, playlist:  playlist)
        song.save()
    }

    func observePlaylists(completion:(playlists:[Playlist]) -> Void) {
        FirebaseController.base.childByAppendingPath("users/\(UserController.currentUser?.identifier ?? "")/playlists").observeEventType(.Value, withBlock: { (data) in
            guard let value = data.value as? [String: [String: AnyObject]] else {
                completion(playlists: [])
                return
            }
            let playlists = value.flatMap{Playlist(json: $1, identifier: $0)}
            completion(playlists: playlists)
        })
    }
    
    static func observePlaylistForIdentifier(identifier: String, completion: (playlist: Playlist?) -> Void) {
        FirebaseController.base.childByAppendingPath("users/\(UserController.currentUser?.identifier ?? "")/playlists/\(identifier)").observeEventType(.Value, withBlock: { (data) in
            guard let jsonValue = data.value as? [String: AnyObject] else {completion(playlist: nil); return}
            let playlist = Playlist(json: jsonValue, identifier: identifier)
            completion(playlist: playlist)
        })
        
    }
    
}









