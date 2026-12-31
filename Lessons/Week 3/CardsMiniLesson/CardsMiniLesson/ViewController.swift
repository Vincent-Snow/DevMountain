//
//  ViewController.swift
//  CardsMiniLesson
//
//  Created by mac-admin on 2/17/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var suitValueLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    @IBAction func drawCardButton(sender: AnyObject) {
        
        CardController.drawACard { (card) -> Void in
            if let card = card {
                dispatch_async(dispatch_get_main_queue(), { () -> Void in
                    self.suitValueLabel.text = "\(card.suit) - \(card.value)"
                })
                
                // Grab image from string on card
                NetworkController.fetchImageAtURL(card.imageURLString, completion: { (image) -> Void in
                    if let image = image {
                        dispatch_async(dispatch_get_main_queue(), { () -> Void in
                            self.imageView.image = image
                        })
                    }
                })
            } else {
                self.suitValueLabel.text = "Error, try again."
            }
        }
        
    }
    
}

