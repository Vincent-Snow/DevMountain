//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

var array = [1, 2, 3, 4, 5, 6, 6, 7]
var cool: [Int] = []

func sick(array: [Int]) {
    for i in array {
        cool.insert(i, atIndex: 0)
    }
    print(cool)
}

sick(array)

func printNumbers(y: Int, x: Int) {
    for i in 0...y {
        if i % x == 0 {
            print(i)
        }
    }
}
printNumbers(100000, x: 101)

