//
//  ViewController.swift
//  iTunesSearch
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var firstResultLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func searchButtonTapped(sender: AnyObject) {
        
        let searchController = SearchResultController()
        
        searchController.searchResultsForTerm(searchTextField.text!) {
            (results) -> Void in
            
            print("i have search results!")
        }
    }

}

