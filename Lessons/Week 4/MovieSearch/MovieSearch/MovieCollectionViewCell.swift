//
//  MovieCollectionViewCell.swift
//  MovieSearch
//
//  Created by mac-admin on 2/24/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class MovieCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var summaryLabel: UILabel!
    
    func updateCellWithMovie(movie:Movie) {
        titleLabel.text = movie.title
        ratingLabel.text = "\(movie.rating)"
        summaryLabel.text = movie.summary
    }
    
    
}
