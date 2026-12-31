//
//  Song+CoreDataProperties.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/14/16.
//  Copyright © 2016 Vints. All rights reserved.
//
//  Choose "Create NSManagedObject Subclass…" from the Core Data editor menu
//  to delete and recreate this implementation file for your updated model.
//

import Foundation
import CoreData

extension Song {

    @NSManaged var artist: String
    @NSManaged var title: String
    @NSManaged var playlist: Playlist

}
