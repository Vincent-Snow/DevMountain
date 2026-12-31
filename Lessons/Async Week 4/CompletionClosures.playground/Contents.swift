//: Playground - noun: a place where people can play

import UIKit
import XCPlayground

XCPlaygroundPage.currentPage.needsIndefiniteExecution = true

func changeMyName(name: String, completion:(success: Bool, name: String) -> Void) {
    let background = dispatch_queue_create("", nil)
    dispatch_async(background) { 
        let randomNumber = Int(arc4random_uniform(2))
        if randomNumber == 1 {
            let newName = "Sick dude"
            completion(success: true, name: newName)
        } else {
            completion(success: false, name: name)
        }
    }
}

changeMyName("vince") { (success, name) in
    if success == true {
        print("my new name is \(name)")
    } else {
        print("my name is still \(name)")
    }
    XCPlaygroundPage.currentPage.finishExecution()
}













