//: Playground - noun: a place where people can play

import UIKit

var stepsArray: [Int] = []
func gameOfThrees(var number: Int) -> [Int] {
    
    if number == 1 {
        stepsArray.append(number)
        return stepsArray
    }
    
    if number % 3 == 0 {
        stepsArray.append(number)
        number = number / 3
       
    } else if (number + 1) % 3 == 0 {
       stepsArray.append(number)
        number = (number + 1) / 3
      
    } else if (number - 1) % 3 == 0 {
       stepsArray.append(number)
        number = (number - 1) / 3
       
    }
   
    return gameOfThrees(number)
}

gameOfThrees(145679)
