//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"


class Car {
    
    private let makeKey = "make"
    private let modelKey = "model"
    private let yearKey = "year"
    
    let make: String
    let model: String
    let year: Int
    
    var fullDescription: String {
        return "The car is a \(year) \(make) \(model)"
    }
    
    var dictionaryRepresentation: [String: AnyObject] {
        
        let carDictionary: [String: AnyObject] = [makeKey: self.make, modelKey: self.model, yearKey: self.year]
        return carDictionary
    }
    
    init(make: String, model: String, year: Int) {
        
        self.make = make
        self.model = model
        self.year = year
    }
    
    init?(dictionary: [String: AnyObject]) {
        
        guard let make = dictionary[makeKey] as? String,
            let model = dictionary[modelKey] as? String,
            let year = dictionary[yearKey] as? Int else {
                self.make = ""
                self.model = ""
                self.year = 0
                return nil
        }
                self.make = make
                self.model = model
                self.year = year
    }
}

// Class to Dictionary


let myCar = Car(make: "Chevy", model: "Cavalier", year: 2003)
//let dreamCar = Car(make: "Tesla", model: "Model S", year: 2025)

print(myCar.fullDescription)
//print(dreamCar.fullDescription)


// Dictionary to Class
let dreamCarDictionary = ["makeKey": "Tesla", "modelKey": "Model S", "yearKey": 2025]
let dreamcar = Car(dictionary: dreamCarDictionary)

let lameCar = Car(make: "Ford", model: "Explorer", year: 2016)
let lameCarDictionary = lameCar.dictionaryRepresentation
let secondLameCar = Car(dictionary: lameCarDictionary)



