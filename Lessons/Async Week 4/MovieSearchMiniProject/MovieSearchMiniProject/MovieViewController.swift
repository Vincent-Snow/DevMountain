//
//  MovieViewController.swift
//  MovieSearchMiniProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

private let reuseIdentifier = "Cell"

class MovieViewController: UIViewController, MovieControllerDelegate, UISearchResultsUpdating, UICollectionViewDataSource, UICollectionViewDelegate {
   
    @IBOutlet weak var collectionView: UICollectionView!
    
    @IBOutlet weak var headerView: UIView!
    
    var searchController: UISearchController?
    
    var movies: [Movie] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        MovieController.sharedInstance.delegate = self
        self.setupSearchController()
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func nowPlayingMoviesChanged() {
        self.collectionView.reloadData()
    }
    
    
    
    func collectionView(collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of items
        return MovieController.sharedInstance.nowPlayingMovies.count
    }
    
    func collectionView(collectionView: UICollectionView, cellForItemAtIndexPath indexPath: NSIndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCellWithReuseIdentifier(reuseIdentifier, forIndexPath: indexPath) as? MovieCollectionViewCell
        
        let movie = MovieController.sharedInstance.nowPlayingMovies[indexPath.row]
        
        cell?.updateWithMovie(movie)
        
        return cell ?? UICollectionViewCell()
    }
    
    func setupSearchController() {
        let resultsController = UIStoryboard(name: "Main", bundle: nil).instantiateViewControllerWithIdentifier("resultsController")
        searchController = UISearchController(searchResultsController: resultsController)
        guard let searchController = searchController else {return}
        searchController.searchBar.placeholder = "Search all movies"
        searchController.searchResultsUpdater = self
        self.headerView.addSubview(searchController.searchBar)
    }
    
    func updateSearchResultsForSearchController(searchController: UISearchController) {
        guard let text = searchController.searchBar.text,
            resultsController = searchController.searchResultsController as? ResultsCollectionViewController else {return}
        MovieController.sharedInstance.searchMovies(text) { (movies) in
            resultsController.filteredMovies = movies
            resultsController.collectionView?.reloadData()
        }
    }
    
    
    
}


