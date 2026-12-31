//
//  FirebaseController.swift
//  Kindling
//
//  Created by mac-admin on 2/29/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation
import Firebase

class FirebaseController {
    static let base = Firebase(url: "https://kindlingvints.firebaseio.com/")
    static let dataRef = base.childByAppendingPath("text")
}
