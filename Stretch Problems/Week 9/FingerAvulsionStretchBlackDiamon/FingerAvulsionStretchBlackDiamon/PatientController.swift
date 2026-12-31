//
//  PatientController.swift
//  FingerAvulsionStretchBlackDiamon
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class PatientController {
    
    static var sharedController = PatientController()
    
    var avulsionArray: [Patient] = []
    func createPatient() -> [Patient] {
        
        let patient1 = Patient(name: "Jimmy Fallon", fingerAvulsion: true)
        let patient2 = Patient(name: "Oprah Winfrey", fingerAvulsion: false)
        let patient3 = Patient(name: "Merrick Garland", fingerAvulsion: true)
        let patient4 = Patient(name: "Kim Jung Un", fingerAvulsion: false)
        let patient5 = Patient(name: "James Pacheco", fingerAvulsion: false)
        
        let patientArray = [patient1, patient2, patient3, patient4, patient5]
        
        for patient in patientArray {
            if patient == patient1 {
                avulsionArray.append(patient)
                print("\(patient.name) has a finger avulsion")
            } else {
                
            }
            
        }
        
        return patientArray
    }
    
}