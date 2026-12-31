//: Playground - noun: a place where people can play

import UIKit

var str = "Hello, playground"

class Patient: Equatable {
    
    let name: String
    let fingerAvulsion: Bool
    
    init(name: String, fingerAvulsion: Bool) {
        self.name = name
        self.fingerAvulsion = fingerAvulsion
    }
    
}

func ==(lhs: Patient, rhs: Patient) -> Bool {
    return lhs.fingerAvulsion == rhs.fingerAvulsion
}

func createPatient() {
    
    let patient1 = Patient(name: "Jimmy Fallon", fingerAvulsion: true)
    let patient2 = Patient(name: "Oprah Winfrey", fingerAvulsion: false)
    let patient3 = Patient(name: "Merrick Garland", fingerAvulsion: true)
    let patient4 = Patient(name: "Kim Jung Un", fingerAvulsion: false)
    let patient5 = Patient(name: "James Pacheco", fingerAvulsion: false)

    let patientArray = [patient1, patient2, patient3, patient4, patient5]
    
    for patient in patientArray {
        if patient == patient1 {
            print("\(patient.name) has a finger avulsion")
        }
    }
}
createPatient()