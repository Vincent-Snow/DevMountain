//
//  RestaurantListTableViewController.swift
//  FirebaseRestaurantList
//
//  Created by mac-admin on 4/28/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class RestaurantListTableViewController: UITableViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        NSNotificationCenter.defaultCenter().addObserver(self, selector: #selector(RestaurantListTableViewController.updateUI), name: "restaurantsUpdated", object: nil)
    }
    
    override func tableView(tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return RestaurantController.sharedInstance.restaurantArray.count
        
    }
    
    override func tableView(tableView: UITableView, cellForRowAtIndexPath indexPath: NSIndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCellWithIdentifier("restaurantCell", forIndexPath: indexPath)
        
        let restaurant = RestaurantController.sharedInstance.restaurantArray[indexPath.row]
        
        cell.textLabel?.text = restaurant.name
        cell.detailTextLabel?.text = restaurant.category
        
        return cell
    }
    
    
    /*
     // Override to support conditional editing of the table view.
     override func tableView(tableView: UITableView, canEditRowAtIndexPath indexPath: NSIndexPath) -> Bool {
     // Return false if you do not want the specified item to be editable.
     return true
     }
     */
    
    
    // Override to support editing the table view.
    override func tableView(tableView: UITableView, commitEditingStyle editingStyle: UITableViewCellEditingStyle, forRowAtIndexPath indexPath: NSIndexPath) {
        if editingStyle == .Delete {
            let restaurant = RestaurantController.sharedInstance.restaurantArray[indexPath.row]
            RestaurantController.sharedInstance.deleteRestaurant(restaurant)
            tableView.deleteRowsAtIndexPaths([indexPath], withRowAnimation: .Fade)
        }
    }
    
    @IBAction func addButtonTapped(sender: AnyObject) {
        var nameTextField: UITextField? = nil
        var categoryTextField: UITextField? = nil
        let alert = UIAlertController(title: "Add a Restaurant", message: nil, preferredStyle: .Alert)
        alert.addTextFieldWithConfigurationHandler { (textField) in
            textField.placeholder = "Name"
            nameTextField = textField
        }
        alert.addTextFieldWithConfigurationHandler { (textField) in
            textField.placeholder = "Category"
            categoryTextField = textField
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .Cancel, handler: nil)
        let addRestaurantAction = UIAlertAction(title: "Add Restaurant", style: .Default) { (_) in
            guard let name = nameTextField?.text,
                category = categoryTextField?.text else { return }
            RestaurantController.sharedInstance.addRestaurant(name, category: category)
            self.tableView.reloadData()
        }
        alert.addAction(cancelAction)
        alert.addAction(addRestaurantAction)
        presentViewController(alert, animated: true, completion: nil)
    }
    
    func updateUI() {
        self.tableView.reloadData()
    }
    /*
     // Override to support rearranging the table view.
     override func tableView(tableView: UITableView, moveRowAtIndexPath fromIndexPath: NSIndexPath, toIndexPath: NSIndexPath) {
     
     }
     */
    
    /*
     // Override to support conditional rearranging of the table view.
     override func tableView(tableView: UITableView, canMoveRowAtIndexPath indexPath: NSIndexPath) -> Bool {
     // Return false if you do not want the item to be re-orderable.
     return true
     }
     */
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepareForSegue(segue: UIStoryboardSegue, sender: AnyObject?) {
     // Get the new view controller using segue.destinationViewController.
     // Pass the selected object to the new view controller.
     }
     */
    
}
