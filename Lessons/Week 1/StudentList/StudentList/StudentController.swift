//
//  StudentController.swift
//  StudentList
//
//  Created by mac-admin on 2/4/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class StudentController: NSObject {
    
    static let sharedInstance = StudentController()
    
    private(set) var students: [Student]
    
    override init() {
        students = StudentController.stagedStudents
    }
    
    static var stagedStudents: [Student] {
        
        return [
                Student(name: "Joshua", phoneNumber: "555-555-5555", homeTown: "South Jordan"),
                Student(name: "Daniel", phoneNumber: "4444-444-4444", homeTown: "Seattle"),
                Student(name: "Adam", phoneNumber: "333-333-3333", homeTown: "Salt Lake")
        ]
    }

}
