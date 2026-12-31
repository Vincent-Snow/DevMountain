//: Playground - noun: a place where people can play

import UIKit

class User {
    
}

class UserController {
    var currentUser: User { get set }
    static let sharedController: UserController()
    
    func addUser(email: String, username: String, password: String, bio: String?, url: String?, completion: (success: Bool, user: User?) -> Void) {
        
    }
    
    func updateUser(user: User
}
