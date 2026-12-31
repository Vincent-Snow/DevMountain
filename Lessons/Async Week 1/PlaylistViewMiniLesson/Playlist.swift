//
//  Playlist.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/14/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import CoreData


class Playlist: NSManagedObject {

// Insert code here to add functionality to your managed object subclass
   convenience init(title: String, context: NSManagedObjectContext = Stack.sharedStack.managedObjectContext) {
        let entity = NSEntityDescription.entityForName("Playlist", inManagedObjectContext: context)!
        self.init(entity: entity, insertIntoManagedObjectContext: context)
        self.title = title
    }
}
