//: Playground - noun: a place where people can play

import UIKit
import XCPlayground
import Foundation

var str = "Hello, playground"

let newView = UIView()
newView.frame = CGRectMake(0,0,300,500)
newView.backgroundColor = .orangeColor()

let yellowSquare = UIView(frame: CGRectMake(0,0,70,70))
yellowSquare.backgroundColor = .yellowColor()
newView.addSubview(yellowSquare)

UIView.animateWithDuration(2.0) { () -> Void in
    yellowSquare.frame = CGRect(x: newView.frame.size.width / 2, y: newView.frame.size.height / 2, width: 70, height: 70)
}


XCPlaygroundPage.currentPage.liveView = newView