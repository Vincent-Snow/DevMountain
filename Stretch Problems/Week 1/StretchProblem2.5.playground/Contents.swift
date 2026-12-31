//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

let workingDict = ["nameKey" : "Derek", "ageKey": 28, "favMovieKey" : "Zoolander"]
let brokenDict = ["nameKey" : "Steeve", "agekey" : 2]

class Person {

    static let nameKey = "nameKey"
    
    let name: String
    let age: Int
    let favMovie: String
    
    init?(dictionary:[String: AnyObject])  {
        
        guard let name = dictionary["nameKey"] as? String,
            age = dictionary["ageKey"] as? Int,
            favMovie = dictionary["favMovieKey"] as? String else {
                self.name = ""
                self.age = 0
                self.favMovie = ""
                return nil
        }
                    self.name = name
                    self.age = age
                    self.favMovie = favMovie
        
        
    }
}

let derek = Person(dictionary: workingDict)
derek?.name

let steeve = Person(dictionary: brokenDict)
steeve?.name
//    let vince = Person(name: "vince", age: "24", favoriteMovie: "zoolander")
//    vince.name


