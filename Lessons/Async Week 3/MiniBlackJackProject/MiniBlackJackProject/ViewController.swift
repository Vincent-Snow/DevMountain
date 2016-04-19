//
//  ViewController.swift
//  MiniBlackJackProject
//
//  Created by mac-admin on 4/19/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var computerCardImageView: UIImageView!
    @IBOutlet weak var playerCardImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        
      
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    @IBAction func playGameButtonTapped(sender: AnyObject) {
       GameController.playGame { (winner, playerCard, computerCard) in
        ImageController.imageForURL(playerCard.imageEndpoint, completion: { (image) in
            self.playerCardImageView.image = image
        })
        ImageController.imageForURL(computerCard.imageEndpoint, completion: { (image) in
            self.computerCardImageView.image = image
        })
        var resultText = ""
        if winner == .Player {
            resultText = "You Win!"
        } else if winner == .Tie {
            resultText = "Its A Tie!"
        } else {
            resultText = "you suck"
        }
        let alert = UIAlertController(title: resultText, message: nil, preferredStyle: .Alert)
        let action = UIAlertAction(title: "Dismiss", style: .Cancel, handler: nil)
        alert.addAction(action)
        self.presentViewController(alert, animated: true, completion: nil)
        
        }
    }

}

