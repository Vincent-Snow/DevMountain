//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

var intArray: [Int] = [2, 26, 3, 13, 8, 44, 6, 23, 9, 11]

//
//func loopArray(intArray: [Int]) {
//    for i in intArray{
//                if i % 13 == 0  {
//            print("didn't learn this one in school")
//        } else {
//            print("thats easy")
//        }
//    }
//}
//
//loopArray(intArray)

func loopArray(intArray: [Int]) {
    var x = 0
    var y = 0
    for i in intArray{
        
        if  x > i {
            y = x
            print (y)
            if y > x {
                print (y)
            }
        }
        
            x = i
        
        
    }
}

loopArray(intArray)


var optionalInt: Int?

print(optionalInt ?? 5)

















