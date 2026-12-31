//: Playground - noun: a place where people can play

import UIKit

class Person {
    var name: String
    var favColor: String?
    var favMovie: String?
    
    init(name:String) {
        self.name = "Vince"
     }
    
    func description() -> String {
        if let movie = favMovie {
            print(movie)
        }
        return "\(name) has a favorite color and it is \(favColor) and his fav movie is \(favMovie)"
    }
    
    
}


let dude = Person(favColor: "blue", favMovie: "force awakens")
dude.favColor
dude.favMovie
dude.name
print("\(dude.name) has a favorite color and it is \(dude.favColor)")