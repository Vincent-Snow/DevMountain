//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"


let array = [11, 23, 43,44, 59, 43, 88, 92, 58, 11, 13, 14, 15]

let multiples = array.filter({$0 % 3 == 0})
print(multiples)

let highest = array.reduce(array[0]) {
    if $0 > $1 {
        return $0
    } else {
        return $1
    }
}

print(highest)

let stringArray = ["I", "Love", "Dev Mountain"]

let coolString = stringArray.reduce("", combine: {$0 + " " + $1})
print(coolString)
