//
//  UserController.swift
//  PlaylistNSUserDefaults
//
//  Created by mac-admin on 5/2/16.
//  Copyright © 2016 Jordan Nelson. All rights reserved.
//

import Foundation
import Firebase

class UserController {
    
    static var currentUser: User?
    
    static func createUser(username: String, email: String, password: String, completion:(user: User?) -> Void) {
        FirebaseController.base.createUser(email, password: password) { (error, userData) in
            if let error = error {
                print(error.localizedDescription)
                completion(user: nil)
            } else {
                guard let uid = userData["uid"] as? String else {
                    completion(user: nil)
                    return
                }
                var user = User(username: username, identifier: uid)
                user.save()
                authorizeUser(email, password: password, completion: { (user) in
                    guard let user = user else {
                        print("\(#function): user not logged in")
                        completion(user: nil)
                        return
                    }
                    completion(user: user)
                })
            }
        }
    }
    
    static func authorizeUser(email: String, password: String, completion: (user: User?) -> Void) {
        FirebaseController.base.authUser(email, password: password) { (error, authData) in
            if let error = error {
                print("\(#function) " + error.localizedDescription)
                self.currentUser = nil
                completion(user: nil)
                return
            } else {
                guard let authData = authData.uid else {
                    print("no user came back with auth data")
                    self.currentUser = nil
                    completion(user: nil)
                    return
                }
                userForIdentifier(authData, completion: { (user) in
                    self.currentUser = user
                    completion(user: user)
                })
            }
        }
    }
    
    static func userForIdentifier(identifier: String, completion: (user: User?) -> Void) {
        FirebaseController.base.childByAppendingPath("users").childByAppendingPath(identifier).observeSingleEventOfType(.Value, withBlock: { (snapshot) in
            guard let jsonValue = snapshot.value as? [String: AnyObject],
                user = User(json: jsonValue, identifier: identifier) else {
                    print("dont have the info you want from \(identifier)")
                    completion(user: nil)
                    return
            }
            completion(user: user)
        })
    }
}