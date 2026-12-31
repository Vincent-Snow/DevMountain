//
//  ViewController.swift
//  Weather
//
//  Created by mac-admin on 4/18/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class WeatherViewController: UIViewController, UISearchBarDelegate {
    
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var weatherImage: UIImageView!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var forecastLabel: UILabel!
    @IBOutlet weak var detailedForecastLabel: UILabel!
    @IBOutlet weak var citySearchbar: UISearchBar!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    func searchBarSearchButtonClicked(searchBar: UISearchBar) {
        guard let searchText = searchBar.text else { return }
        WeatherController.searchForWeather(searchText) { (weather) in
            guard let weather = weather else {return}
            self.cityNameLabel.text = weather.cityName
            self.detailedForecastLabel.text = weather.description
            self.temperatureLabel.text = String(weather.temp)
        }
    }

}

