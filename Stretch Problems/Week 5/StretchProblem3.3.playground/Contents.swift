//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

//func convertToScientificNotation(number: Float) -> String {
//    if number < 10 && number > 0 {
//        return "\(number) * 10 ^ "
//    }
//    if number > 0 {
//        number / 10
//    }
//
//}
//
infix operator ** {}


func  ** (num: Float, power: Float) -> Float{
    return pow(num, power)
}

func convertToScientificNotation(number: Float) -> String {
    if number > 0 {
        
        let numberString = String(Int(number)).characters.count
        let finalNumber = number / (10.0  ** Float(numberString - 1))
        return "\(finalNumber) * 10 ^ \(numberString - 1)"
        
    } else if number < 1 && number > -1 {
        
    } else {
        
        let numberString = String(Int(number)).characters.count
        let finalNumber = number / (10.0  ** Float(numberString-2))
        return "\(finalNumber) * 10 ^ \(numberString - 2)"
    }
    
}
convertToScientificNotation(0.0999)