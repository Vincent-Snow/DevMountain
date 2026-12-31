//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

func gcd(x: Int, y: Int) -> Int {
    if y == 0 {
        return x
        } else {
        if x > y {
            return gcd(x - y, y: y)
        } else {
            return gcd(y - x, y: x)
        }
    }
}
gcd(24, y: 32)

gcd(16384, y: 2048)
gcd(32768, y: 2048)
gcd(0, y: 0)
gcd(2, y: 2)
gcd(0, y: 1)
gcd(-1, y: 0)
gcd(8, y: 3)