//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

struct Person {
    let firstName: String
    let lastName: String
    let age: Int
    
    func greet(salutation: () -> Void) {
        
        
        salutation()
    }
}

let person1 = Person(firstName: "vince", lastName: "snow", age: 24)
let person2 = Person(firstName: "coolo", lastName: "cool", age: 15)
let person3 = Person(firstName: "noce", lastName: "nice", age: 90)

let people = [person1, person2, person3]

let firstNames = people.map({$0.firstName})

let lastNames = people.map({$0.lastName})
print(lastNames)
print(firstNames)
let ageOfPeople = people.sort({$0.age < $1.age})
print(ageOfPeople)
let oldPeople = people.filter({$0.age > 30})
print(oldPeople)
