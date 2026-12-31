//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

let namesArray: [String] = ["vince", "brock", "alex", "parker", "danny d", "gibson"]
let daysOfTheWeekArray: [Int] = [1, 2, 3, 4, 5, 6, 7]
let oddsFished: [Bool] = [true, false]

func oddsThatWentFishing() -> (String, Int, Bool) {
    
    let randomNameNumber = Int(arc4random_uniform(UInt32(namesArray.count)))
    let randomDayOfWeekNumber = Int(arc4random_uniform(UInt32(daysOfTheWeekArray.count)))
    let randomOddsFishedNumber = Int(arc4random_uniform(UInt32(oddsFished.count)))
    
    let randomName = namesArray[randomNameNumber]
    let randomDayOfWeek = daysOfTheWeekArray[randomDayOfWeekNumber]
    let randomOddsFished = oddsFished[randomOddsFishedNumber]
    
    
    let totalOdds = (randomName, randomDayOfWeek, randomOddsFished)
    
    return totalOdds
    
}

print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
print(oddsThatWentFishing())
