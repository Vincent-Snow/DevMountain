//
//  RepresentativeController.swift
//  Representative
//
//  Created by mac-admin on 4/20/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class RepresentativeController {
    
    static let baseURLString = "http://whoismyrepresentative.com"
    
    static func searchURLByState(state: String) -> NSURL {
        return NSURL(string: RepresentativeController.baseURLString + "/getall_reps_bystate.php?state=\(state)&output=json")!
    }
    
    static func searchRepsByState
}