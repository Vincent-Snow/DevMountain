//
//  SongTableViewController.swift
//  PlaylistViewMiniLesson
//
//  Created by mac-admin on 4/6/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class SongTableViewController: UITableViewController {
    
    @IBOutlet weak var artistTextField: UITextField!
    @IBOutlet weak var songTextField: UITextField!
    
    var playlist: Playlist?
    var songs: [Song] {
        guard let playlist = playlist else {return []}
        let songSet = playlist.songs
        return (Array(songSet) as? [Song]) ?? []
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
      
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    // MARK: - Table view data source
    
  
    
    override func tableView(tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
       // guard let playlist = playlist else {return 0}
        return songs.count
    }
    
    
    override func tableView(tableView: UITableView, cellForRowAtIndexPath indexPath: NSIndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCellWithIdentifier("songCell", forIndexPath: indexPath)
        
        let song = songs[indexPath.row]
        
        cell.textLabel?.text = song.title
        cell.detailTextLabel?.text = song.artist
        
        return cell
    }
    
    @IBAction func addSongButtonTapped(sender: AnyObject) {
        guard let playlist = playlist,
            songTitle = songTextField.text,
            artistTitle = artistTextField.text else { return }
        SongController.createSong(artistTitle, title: songTitle, playlist: playlist)
        tableView.reloadData()
        
    }
    
   /*
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
     // Get the new view controller using segue.destinationViewController.
     // Pass the selected object to the new view controller.
     }
     */
    
}
