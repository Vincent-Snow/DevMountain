//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

//Grand Central Dispatch

var label = UILabel()

//I want to go and fetch some data with the function below.
func fetchData(completion: () -> Void)
{
    if let data = 0 {
        dispatch_async(dispatch_get_main_queue(), { () -> Void in
            UILabel =
        })
    }
}



//The above function will cause the screen to freeze until it is done fetching its data

//I want to though put the data that is returned onto the screen via a label.

//How would I do this?
