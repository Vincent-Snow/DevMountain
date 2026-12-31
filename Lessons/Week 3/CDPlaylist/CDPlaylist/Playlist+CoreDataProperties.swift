//
//  Playlist+CoreDataProperties.swift
//  CDPlaylist
//
//  Created by mac-admin on 2/15/16.
//  Copyright © 2016 Vints. All rights reserved.
//
//  Choose "Create NSManagedObject Subclass…" from the Core Data editor menu
//  to delete and recreate this implementation file for your updated model.
//

import Foundation
import CoreData

extension Playlist {

    @NSManaged var name: String?
    @NSManaged var songs: NSSet?

}
