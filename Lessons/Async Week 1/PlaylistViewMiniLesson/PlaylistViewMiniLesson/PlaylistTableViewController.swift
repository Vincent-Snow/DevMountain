//
//  PlaylistTableViewController.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class PlaylistTableViewController: UITableViewController {

    @IBOutlet weak var playlistNameTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    // MARK: - Table view data source


    override func tableView(tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return PlaylistController.sharedController.playlists.count
    }

    override func tableView(tableView: UITableView, cellForRowAtIndexPath indexPath: NSIndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCellWithIdentifier("playlistCell", forIndexPath: indexPath)
        
        let playlist = PlaylistController.sharedController.playlists[indexPath.row]
        
        cell.textLabel?.text = playlist.title

        return cell
    }
    
 
    @IBAction func addPlaylistButtonTapped(sender: AnyObject) {
        if let playlistName = playlistNameTextField.text {
        PlaylistController.createPlaylist(playlistName)
            tableView.reloadData()
        }
    }



    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
        if segue.identifier == "toPlaylistDetail" {
            guard let songTableViewController = segue.destinationViewController as? SongTableViewController, cell = sender as? UITableViewCell, indexPath = tableView.indexPathForCell(cell) else {return}
            let playlist = PlaylistController.sharedController.playlists[indexPath.row]
            songTableViewController.playlist = playlist
        }
    }
    

}
