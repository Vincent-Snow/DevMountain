//: Playground - noun: a place where people can play

import UIKit

class Car {
    
    let kMake = "make"
    let kModel = "model"
    let kYear = "year"
    let kNumberOfDoors = "numberOfDoors"
    let kSport = "sport"
    
    let make: String
    let model: String
    let year: Int
    let numberOfDoors: Int
    let sport: Bool
    
    var dictionaryCopy: [String: AnyObject] {
    
        return [kMake: make, kModel: model, kYear: year, kNumberOfDoors: numberOfDoors, kSport: sport]
        
    }
    
    init(make: String, model: String, year: Int, numberOfDoors: Int, sport: Bool) {
        self.make = make
        self.model = model
        self.year = year
        self.numberOfDoors = numberOfDoors
        self.sport = sport
        
    }
    
    init?(carDict: [String: AnyObject]) {
        guard let make = carDict["make"] as? String,
        model = carDict["model"] as? String,
        year = carDict["year"] as? Int,
        numberOfDoors = carDict["numberOfDoors"] as? Int,
            sport = carDict["sport"] as? Bool else { return nil }
        self.make = make
        self.model = model
        self.year = year
        self.numberOfDoors = numberOfDoors
        self.sport = sport
    }


}
let vinceCar = Car(make: "Chevy", model: "Cavalier", year: 2003, numberOfDoors: 4, sport: false)

let vinceCarDictionary = vinceCar.dictionaryCopy

let vinceCopy = Car(carDict: vinceCarDictionary)

print(vinceCopy)

if let vinceCar = vinceCopy {
    print(vinceCar.make)
}
