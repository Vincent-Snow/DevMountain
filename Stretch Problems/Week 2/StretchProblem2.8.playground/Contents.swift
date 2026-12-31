//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

var names = ["James", "John", "Rick"]
var days = [0,1,2,3,4,5,6]
var odds = [true, false, false]

func fishing() -> (name: String, day: Int, goneFishing: Bool) {
    
    let randomNames = Int(arc4random_uniform(UInt32(names.count)))
    let randomDay = Int(arc4random_uniform(UInt32(days.count)))
    let randomOdds = Int(arc4random_uniform(UInt32(odds.count)))

    //let fishingOdds = (name: names[randomNames], day: days[randomDay], goneFishing: odds[randomOdds])
    let name = names[randomNames]
    let day = days[randomDay]
    let goneFishing = odds[randomOdds]
    
    return (name, day, goneFishing)
    
}

let fishingOdds = fishing()

print(fishingOdds.2)









  let diceRoll = Int(arc4random_uniform(4) + 0)
