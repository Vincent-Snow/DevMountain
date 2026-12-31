//
//  RestaurantController.swift
//  FirebaseIntroMiniLesson
//
//  Created by mac-admin on 2/29/16.
//  Copyright © 2016 Jordan Nelson. All rights reserved.
//

import Foundation
import Firebase

public let RestaurantsUpdatedNotification = "RestaurantsUpdatedNotification"

class RestaurantController {
    
    static let sharedController = RestaurantController()
    
    var restaurants: [Restaurant] {
        didSet {
            let nc = NSNotificationCenter.defaultCenter()
            nc.postNotificationName(RestaurantsUpdatedNotification, object: self)
        }
    }
    
    init() {
        self.restaurants = []
        loadRestaurants()
    }
    
    func loadRestaurants() {
        
        FirebaseController.restaurantsRef.observeEventType(FEventType.Value, withBlock: { (snapshot) -> Void in
            
            for restaurantDictionary in snapshot.children {
                if let unwrappedRestaurant = restaurantDictionary as? [String: AnyObject] {
                    if let restaurant = Restaurant(dictionary: unwrappedRestaurant) {
                        self.restaurants.append(restaurant)
                    }
                }
            }
        })
    }
    
    func addRestaurant(restaurant: Restaurant) {
        let newRestaurantsRef = FirebaseController.restaurantsRef.childByAutoId()
        newRestaurantsRef.setValue(restaurant.dictionaryCopy())
    }
}