//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"


class Car: Equatable {
    
    var year: String
    var make: String
    var model: String
    
    init(year: String, make: String, model:String) {
        
        self.year = year
        self.make = make
        self.model = model
    }
    


   
}

func ==(lhs: Car, rhs: Car) -> Bool {
//   return lhs.year == rhs.year && lhs.make == rhs.make && lhs.model == rhs.model
    return ObjectIdentifier(lhs) == ObjectIdentifier(rhs)
}



let car1 = Car(year: "2010", make: "Honda", model: "Civic Si")
let car2 = Car(year: "2001", make: " Toyota", model: "Tacoma")
let car3 = Car(year: "2010", make: "Honda", model: "Civic Si")

if car1 == car3 {
    print("thats the same car")
} else {
    print("Those are different cars.")
}

if car1 == car2 {
    print("thats the same car")
} else {
    print("those are different cars.")
}

if "this" == "that" {
    print("equal")
} else {
    print("not equal")
}
