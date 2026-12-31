//: Playground - noun: a place where people can play

import UIKit
import XCPlayground

var str = "Hello, playground"

XCPlaygroundPage.currentPage.needsIndefiniteExecution = true

func changeMyName(name: String, completion: (success: Bool, name: String) -> Void) {
    dispatch_async(dispatch_queue_create("myQueue", nil)) { () -> Void in
        let random = Int(arc4random_uniform(2))
        if random == 0 {
            let newName = "vince"
            completion(success: true, name: newName)
//            print("your name was changed to \(name)")
        } else if random == 1 {
            completion(success: false, name: name)
        }
        
        
    }
}

changeMyName("Vince") { (success, name) -> Void in
    if success {
        print("my name was changed to \(name)")
    } else {
        print("my name was not changed")
    }
}
changeMyName("v1nce") { (success, name) -> Void in
    if success {
        print("my name was changed to \(name)")
    } else {
        print("my name was not changed")
    }
}
changeMyName("vinc3") { (success, name) -> Void in
    if success {
        print("my name was changed to \(name)")
    } else {
        print("my name was not changed")
    }
}
changeMyName("viNce") { (success, name) -> Void in
    if success {
        print("my name was changed to \(name)")
    } else {
        print("my name was not changed")
    }
}