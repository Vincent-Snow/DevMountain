//
//  MovieCollectionViewCell.swift
//  MovieSearchMiniProject
//
//  Created by mac-admin on 4/26/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class MovieCollectionViewCell: UICollectionViewCell {
   
    @IBOutlet weak var movieImageView: UIImageView!
    
    @IBOutlet weak var movieTitleLabel: UILabel!
    
    func updateWithMovie(movie: Movie) {
        self.movieTitleLabel.text = movie.title
    }
}
