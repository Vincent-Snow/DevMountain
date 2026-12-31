//
//  ListViewController.swift
//  CDPlaylist
//
//  Created by mac-admin on 2/15/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class ListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var nameField: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

  
    @IBAction func addButtonTapped(sender: AnyObject) {
        if nameField.text?.isEmpty != true {
        PlaylistController.sharedController.createPlaylist(nameField.text!)
            nameField.text = ""
            tableView.reloadData()
        }
    }
    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        let cell = sender as! UITableViewCell
        if let indexPath = tableView.indexPathForCell(cell) {
            let playlist = PlaylistController.sharedController.myPlaylists![indexPath.row]
            let vc = segue.destinationViewController as! PlaylistDetailViewController
            vc.playlist = playlist
        }
    }


}

extension ListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(tableView: UITableView, cellForRowAtIndexPath indexPath: NSIndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCellWithIdentifier("playlistCell", forIndexPath: indexPath)
        
        if let playlists = PlaylistController.sharedController.myPlaylists {
            let playlist = playlists[indexPath.row]
            cell.textLabel?.text = playlist.name
            if let songs = playlist.songs {
                cell.detailTextLabel?.text = "\(songs.count) songs"
            }
            
        }
        
        
        return cell
    }
    
    func tableView(tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let playlists = PlaylistController.sharedController.myPlaylists {
            return playlists.count
        } else {
            return 0
        }
    }
}

