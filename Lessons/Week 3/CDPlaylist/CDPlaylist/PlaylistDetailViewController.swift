//
//  PlaylistDetailViewController.swift
//  CDPlaylist
//
//  Created by mac-admin on 2/15/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class PlaylistDetailViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var titleField: UITextField!
    @IBOutlet weak var artistField: UITextField!

    var playlist: Playlist?
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateViewWithPlaylistDetails(self.playlist!)

        // Do any additional setup after loading the view.
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    override func viewWillAppear(animated: Bool) {
        tableView.reloadData()
    }
    
    @IBAction func addButtonTapped(sender: AnyObject) {
        if let playlist = playlist, let title = titleField.text, let artist = artistField.text {
            
            PlaylistController.sharedController.createSong(title, artist: artist, playlist: playlist)
            titleField.text = ""
            artistField.text = ""
            tableView.reloadData()
        }
        
    }
    
    func updateViewWithPlaylistDetails(playlist: Playlist) {
        title = playlist.name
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


extension PlaylistDetailViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(tableView: UITableView, cellForRowAtIndexPath indexPath: NSIndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCellWithIdentifier("songCell", forIndexPath: indexPath)
        
        
        if let songSet = playlist?.songs {
            let songs = Array(songSet) as! [Song]
            let song = songs[indexPath.row]
            
            cell.textLabel?.text = song.title
            cell.detailTextLabel?.text = song.artist
        }
        
        
        
        return cell
    }
    
    func tableView(tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if let songSet = playlist?.songs {
            let songs = Array(songSet) as! [Song]
            return songs.count
        } else {
            return 0
        }
    }
    
}
