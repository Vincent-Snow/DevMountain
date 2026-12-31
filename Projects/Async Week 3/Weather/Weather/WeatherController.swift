//
//  WeatherControlle.swift
//  Weather
//
//  Created by mac-admin on 4/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import Foundation

class WeatherController {
    
    private static let APIkey = "YOUR_API_KEY"
    static let baseURL = "http://api.openweathermap.org/data/2.5/weather?units=imperial&appid=YOUR_API_KEYq="
    
    static func searchForWeather(searchString: String, completion: (weather: Weather?) -> Void) {
        let searchURLString = baseURL + searchString
        NetworkContoller.dataAtURL(searchURLString) { (success, data) in
            guard let data = data,
                json = NetworkContoller.serializeDataAsJson(data) else {completion(weather: nil); return}
            let weather = Weather(dictionary: json)
            dispatch_async(dispatch_get_main_queue(), {
                completion(weather: weather)
            })
        }
    }
}