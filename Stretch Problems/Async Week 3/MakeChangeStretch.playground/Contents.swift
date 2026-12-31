//: Playground - noun: a place where people can play

import UIKit

func takeMoneyMakeChange(money: Double) -> String {
    var money = money
    
    var numberOfPennies: Int
    var numberOfNickels: Int
    var numberOfDimes: Int
    var numberOfQuarters: Int
    var quarterString: String
    var dimeString: String
    var nickelString: String
    var pennyString: String

    money = money * 100
    numberOfQuarters = Int(money / 25)
    money = money - (Double(numberOfQuarters) * 25)
    numberOfDimes = Int(money / 10)
    money = money - (Double(numberOfDimes) * 10)
    numberOfNickels = Int(money / 5)
    money = money - (Double(numberOfNickels) * 5)
    numberOfPennies = Int(money)

    if numberOfQuarters == 1 {
        quarterString = "quarter"
    } else {
        quarterString = "quarters"
    }
    
    if numberOfDimes == 1 {
        dimeString = "dime"
    } else {
        dimeString = "dimes"
    }
    
    if numberOfNickels == 1 {
        nickelString = "nickel"
    } else {
       nickelString = "nickels"
    }
    
    if numberOfPennies == 1 {
        pennyString = "penny"
    } else {
        pennyString = "pennies"
    }
    
    
    return "Your change is \(numberOfQuarters) \(quarterString), \(numberOfDimes) \(dimeString), \(numberOfNickels) \(nickelString) and \(numberOfPennies) \(pennyString)"
}

func takeAmount(cost: Double, amountPaid: Double) -> String {
    var change = amountPaid - cost

  return  takeMoneyMakeChange(change)

}

takeAmount(14.99, amountPaid: 20.00)

