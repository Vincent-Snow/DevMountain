//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

var stretchArray = [11, 23, 43, 44, 59, 43, 88, 92, 58, 11, 13, 14, 15, 3, 6, 9]

var multiplesOfThreeArray = stretchArray.filter { (number) -> Bool in
    return number % 3 == 0
}
print(multiplesOfThreeArray)

let cool = stretchArray.reduce(0,combine: {$0 + $1})
print(cool)

var largest = stretchArray.reduce(Int.min, combine: {max ($0, $1)})
print(largest)

var iLoveDevMountain = ["I", "Love", "Dev", "Mountain"]

var sentence = iLoveDevMountain.reduce("", combine: {$0 + " " + $1})
print(sentence)

var blackDiamond = [["mama": "too cold", "papa": "too hot", "baby": "just right"]]

var answer = blackDiamond.flatMap{ $0 }
print(answer)

//var sick = answer.reduce(answer.first, combine: {$0  + $1})
