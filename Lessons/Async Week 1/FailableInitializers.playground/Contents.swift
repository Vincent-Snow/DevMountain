//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

class Person {
    
    let name: String
    let favMovie: String
    let age: Int
    
    init?(dictionary: [String: AnyObject]) {
       guard let namekey = dictionary["name"] as? String,
        favMovieKey = dictionary["favMovie"] as? String,
             ageKey = dictionary["age"] as? Int else { return nil }
        self.name = namekey
        self.favMovie = favMovieKey
        self.age = ageKey
    }
    
    
}

let niceDict = ["nameKey" : ["imageKey" : ["url" : "niceUrl"]], "ageKey" : 12, "schoolKey" : "DevMtn"]






if let cool = niceDict["nameKey"] as? [String : [ String: AnyObject]] {
    
    if let neato = cool["imageKey"] {
        print(neato)
        if let url = neato["url"] {
            print(url)
        }
    }
}
let nce = niceDict["ageKey"] as? Int
print(nce)
//print(cool)
