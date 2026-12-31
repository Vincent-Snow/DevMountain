//
//  Song.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/14/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData


class Song: NSManagedObject {

// Insert code here to add functionality to your managed object subclass
   convenience init(artist: String, title: String, playlist: Playlist, context: NSManagedObjectContext = Stack.sharedStack.managedObjectContext) {
        let entity = NSEntityDescription.entityForName("Song", inManagedObjectContext: context)!
        self.init(entity: entity, insertIntoManagedObjectContext: context)
        self.artist = artist
        self.title = title
        self.playlist = playlist
    }
}
