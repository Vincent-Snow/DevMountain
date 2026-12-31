//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

func changeAmount(change: Double) -> String {
    
  
    let intChange = change * 100
    
    
    //2.15 
    let dollars = Int(intChange) / 100
    let quarters = Int(intChange % 100) / 25
    let dimes = Int((intChange % 100) % 25) / 10
    let nickels = Int(((intChange % 100) % 25) % 10) / 5
    let pennies = Int((((intChange % 100) % 25) % 10) % 5)
    
    let changeReturn = "Your change is \(dollars) dollars, \(quarters) quarters, \(dimes) dimes, \(nickels) nickels, and \(pennies) pennies"
    return changeReturn
    
    
}

changeAmount(2.02)


func blackDiamond(cost: Double, amountPaid: Double) -> String {
    
    let x = amountPaid - cost
    let change = changeAmount(x)
    
    return change
}

//blackDiamond(7.99, amountPaid: 10.00)