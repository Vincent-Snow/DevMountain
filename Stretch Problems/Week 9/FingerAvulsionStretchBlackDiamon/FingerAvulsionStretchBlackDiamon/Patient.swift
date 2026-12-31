//
//  Patient.swift
//  FingerAvulsionStretchBlackDiamon
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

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

