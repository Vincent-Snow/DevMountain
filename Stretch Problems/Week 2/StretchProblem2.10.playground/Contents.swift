//: Playground - noun: a place where people can play

import UIKit

var currentDay = 10
var currentYear = 2016
var currentMonth = 2


struct Birthday {
    let year: Int
    let month: Int
    let day: Int
    
}

struct Name {
    let firstName: String
    let lastName: String
    
}

struct Person {
    let dateOfBirth: Birthday
    let legalName: Name
    
   
    
    var age: Int {
        get {
            
            let today = NSDate()
            let calendar = NSCalendar.currentCalendar()
            let components = calendar.components([.Day, .Month, .Year], fromDate: NSDate)
            let birthdayComponents = NSDateComponents()
            birthdayComponents.day =dateOfBirth.day
            birthdayComponents.month = dateOfBirth.month
            birthdayComponents.year = dateOfBirth.year
            let birthday = calendar.dateFromComponents(birthdayComponents)
            
            
            var yearsOld = currentYear - dateOfBirth.year
        
            if dateOfBirth.month >= currentMonth && dateOfBirth.day > currentDay {
                yearsOld = yearsOld - 1
                
            }
            
         return yearsOld
        }
    }
    
}

let vints = Person(dateOfBirth: Birthday(year: 1991, month: 9, day: 17), legalName: Name(firstName: "Vincent", lastName: "Snow"))
print("Vints was born \(vints.dateOfBirth.month) \(vints.dateOfBirth.day)th \(vints.dateOfBirth.year)")
print("\(vints.legalName.firstName) \(vints.legalName.lastName)")
vints.age











//var isOn: Bool {
//get {
//    if timer != nil {
//        return true
//    } else {
//        return false
//    }
//}
//}
//var string: String {
//get {
//    let totalSeconds = Int(self.seconds)
//    
//    let hours = totalSeconds / 3600
//    let minutes = (totalSeconds - (hours * 3600)) / 60
//    let seconds = totalSeconds - (hours * 3600) - (minutes * 60)
//    
//    var hoursString = ""
//    if hours > 0 {
//        hoursString = "\(hours):"
//    }
//    
//    var minutesString = ""
//    if minutes < 10 {
//        minutesString = "0\(minutes):"
//    } else {
//        minutesString = "\(minutes):"
//    }
//    
//    var secondsString = ""
//    if seconds < 10 {
//        secondsString = "0\(seconds)"
//    } else {
//        secondsString = "\(seconds)"
//    }
//    
//    return hoursString + minutesString + secondsString
//}
//}