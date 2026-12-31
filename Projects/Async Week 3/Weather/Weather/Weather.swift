//
//  Weather.swift
//  Weather
//
//  Created by mac-admin on 4/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class Weather {
    
    static let kWeather = "weather"
    static let kMain = "main"
    static let kDescription = "description"
    static let kIcon = "icon"
    static let kTemp = "temp"
    static let kCityName = "name"
    
    let description: String
    let iconString: String
    let temp: Float?
    let cityName: String
    
    var temperatureC: Float {
        guard let temp = temp else {return 0.0}
        let tempInC = temp - 273.15
        
        return tempInC
    }
    
    init?(dictionary: [String: AnyObject]) {
        guard let weatherArray = dictionary[Weather.kWeather] as? [[String: AnyObject]],
            weatherDictionary = weatherArray.first,
            description = weatherDictionary[Weather.kDescription] as? String,
            iconString = weatherDictionary[Weather.kIcon] as? String,
            main = dictionary[Weather.kMain] as? [String: AnyObject],
            temp = main[Weather.kTemp] as? Float,
            cityName = dictionary[Weather.kCityName] as? String else {return nil}
        
        self.description = description
        self.iconString = iconString
        self.temp = temp
        self.cityName = cityName
        
        
    }
}