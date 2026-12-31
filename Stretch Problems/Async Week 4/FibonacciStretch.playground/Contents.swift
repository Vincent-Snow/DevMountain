//: Playground - noun: a place where people can play

import UIKit

var x = 1
var y = 0
var z = 1
var storedNumber = 0

func fib(number: Int) -> String {
    y = x
    x = y + z
    y = z
    z = x + y
    
    
    if x > number {
        return "the number closest to your number is \(storedNumber)"
    } else {
        print("y:\(y)")
        print("x:\(x)")
        storedNumber = x
        fib(number)
    }
    return "all done"
}
fib(1597)
