//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

let arr = [1,2,3,4,5,6]
let multipledArr = arr.map(){Bool($0 > 2)}

let mapArr = arr.map(){Bool($0 > 2)}
mapArr

let newArr = [[1,2,3],[4,5,6]]
let nestedArr = newArr.map(){($0.map({$0 * 2}))}
nestedArr

let flatMapArray = newArr.flatMap{$0.map(){$0 * 2}}
flatMapArray

let arr2: [Int?] = [nil, 2, 4, nil, 7]
let flatMapped = arr2.flatMap(){$0}
flatMapped

class Person {
    let name: String
    let age: Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

let personDictionary = ["james": 25, "Jodie": 25, "Sophie": 2]
let flatDictionary = personDictionary.map { Person(name: $0.0, age: $0.1)}
flatDictionary
