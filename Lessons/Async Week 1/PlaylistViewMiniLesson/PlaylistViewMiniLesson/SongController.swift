//
//  SongController.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class SongController {
    
    static func createSong(artist: String, title: String, playlist: Playlist) {
        let _ = Song(artist: artist, title: title, playlist: playlist)
        PlaylistController.saveToPersistantStore()
    }
    
  
    
}