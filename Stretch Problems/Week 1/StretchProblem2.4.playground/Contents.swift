//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"


class Patient: Equatable {
    
    var name: String = ""
    var fingerAvulsion: Bool
    
    init(name: String, fingerAvulsion: Bool) {
        self.name = name
        self.fingerAvulsion = fingerAvulsion
    }
}



func == (lhs: Patient, rhs: Patient) -> Bool {
   return lhs.fingerAvulsion == rhs.fingerAvulsion
}

func patient() {
    let jimmyFallon = Patient(name:"Jimmy Fallon", fingerAvulsion: true)
    
    
    var patientList: [Patient] {
        
        let person1 = Patient(name: "Jay Leno", fingerAvulsion: true)
        let person2 = Patient(name: "David Letterman", fingerAvulsion: true)
        let person3 = Patient(name: "Conan O'Brien", fingerAvulsion: false)
        let person4 = Patient(name: "Oprah", fingerAvulsion: false)
        return [person1, person2, person3, person4]
    }
    
        for i in patientList {
            if jimmyFallon == i {
                print("they has a finger avulsion")
        }
    }
}

patient()