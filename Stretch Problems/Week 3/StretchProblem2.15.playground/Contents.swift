//: Playground - noun: a place where people can play

import UIKit

func digitalAlarm(time: Int) {
    let timeString = String(time)
    let array = timeString.characters.map{Int(String($0)) ?? 0}
    for i in array {
        let x = Int(i)
        if x == 1 {
            print("|")
            print("|")
            print("|")
            print("|")
            print("|")
        }
    }
}

digitalAlarm(1)


let number = "123456"

let array = number.characters.map{Int(String($0)) ?? 0}


func one() {
    print("|")
    print("|")
    print("|")
    print("|")
    print("|")
}

func two() {
    print(" ____")
    print("     |")
    print(" ____")
    print("|  ")
    print(" ____")
}

func three() {
    print("___")
    print("    |")
    print("___")
    print("    |")
    print("___")
}

func four() {
    print("|    |")
    print("|    |")
    print(" ___ ")
    print("     |")
    print("     |")
}



