//
//  PlanetDetailViewController.swift
//  SolarSystem
//
//  Created by mac-admin on 2/3/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import UIKit

class PlanetDetailViewController: UIViewController {
    
    @IBOutlet weak var planetImageView: UIImageView!
    @IBOutlet weak var planetDiameterLabel: UILabel!
    @IBOutlet weak var planetDistanceLabel: UILabel!
    @IBOutlet weak var lengthOfDayLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    

    func updateWithPlanet(planet: Planet) {
        //let planet = PlanetController.planets[indexPath.row]
        
        planetDiameterLabel.text = "\(planet.diameter)"
        planetDistanceLabel.text = "\(planet.millionKMsFromSun)"
        lengthOfDayLabel.text = "\(planet.dayLength)"
        planetImageView.image = UIImage(named: planet.imageName)
    
    
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        // Get the new view controller using segue.destinationViewController.
        // Pass the selected object to the new view controller.
    }
    */

}
