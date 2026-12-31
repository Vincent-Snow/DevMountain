//
//  ResultsCollectionViewController.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

private let reuseIdentifier = "Cell"

class ResultsCollectionViewController: UICollectionViewController {
    
    var filteredMovies: [Movie] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    
    override func collectionView(collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of items
        return filteredMovies.count
    }
    
    override func collectionView(collectionView: UICollectionView, cellForItemAtIndexPath indexPath: NSIndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCellWithReuseIdentifier(reuseIdentifier, forIndexPath: indexPath) as? MovieCollectionViewCell
        let movie = filteredMovies[indexPath.row]
        cell?.updateWithMovie(movie)
        return cell ?? UICollectionViewCell()
        
    }
}
