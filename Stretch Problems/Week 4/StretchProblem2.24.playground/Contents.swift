//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"


func fib(number: Int) {
    var x: Int = 1
    var y: Int = 0
    var z: Int = 0
    var evenValue: Int = 0
    
    while x <= number {
            //z = x + y
            z = x
            x = z + y
            y = z
        print("\(y)      nice")
        if y % 2 == 0 {
            evenValue = y + evenValue
            print(evenValue)
        }
    
        
    }
    
}

fib(400000000)




// 0 1 1 2 3 5 8 13 21 34 55 89


//func fibonacci(number: Int) -> Int {
//    var thisFib = 1
//    var lastFib = 0
//    var placeholder = 0
//    
//    while thisFib <= number {
//        placeholder = thisFib
//        thisFib += lastFib
//        lastFib = placeholder
//    }
//}
//
//
//






































