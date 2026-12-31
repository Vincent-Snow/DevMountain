//
//  PlaylistController.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData

class PlaylistController {
    
    static let kPlaylists = "playlist"
    
    static let sharedController = PlaylistController()
    
    var playlists: [Playlist] {
        let context = Stack.sharedStack.managedObjectContext
        let request = NSFetchRequest(entityName: "Playlist")
        let playlists = (try? context.executeFetchRequest(request)) as? [Playlist]
        return playlists ?? []
    }
    
    static func createPlaylist(title: String) {
        let _ = Playlist(title: title)
        saveToPersistantStore()
    }
    
    static func saveToPersistantStore() {
       let _ = try? Stack.sharedStack.managedObjectContext.save()
     
    }
    

}
