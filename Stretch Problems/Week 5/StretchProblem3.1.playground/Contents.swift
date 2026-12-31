//: Playground - noun: a place where people can play

import UIKit

func palindrome(palindrome: NSObject) {
 
    
    let reverse = String(String(palindrome).characters.reverse())/*.lowercaseString*/

    if reverse == String(palindrome) {
        print ("\(palindrome) is a palindrome!!!")
    }
}

palindrome("rats live on no evil star")
palindrome(90000000000000009)
palindrome(80.291)
palindrome(10000.00001)
palindrome(9)
palindrome(false)
palindrome("Goldlog")
palindrome("1u1i1u1")
palindrome([1])


var array = [1,2,3,4,5,6]
let reverseArray = array.reverse()
print(reverseArray)
let stringArray = String(array)
String(stringArray.characters.reverse())

for i in 100...999 {
    for y in 100...999 {
        palindrome(i * y)
    }
}
