//
//  Student.swift
//  StudentList
//
//  Created by mac-admin on 2/4/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class Student: NSObject {
    let name: String
    let phoneNumber: String
    let homeTown: String
    
    init(name: String, phoneNumber: String, homeTown: String) {
        self.name = name
        self.phoneNumber = phoneNumber
        self.homeTown = homeTown
        
    }
}

