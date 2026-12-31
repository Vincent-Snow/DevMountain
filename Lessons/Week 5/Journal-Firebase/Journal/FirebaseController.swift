//
//  FirebaseController.swift
//  Journal
//
//  Created by mac-admin on 2/29/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import Foundation
import Firebase

class FirebaseController {
    static let base = Firebase(url: "https://journalvints.firebaseio.com/")
    static let entryBase = base.childByAppendingPath("entries")
}
