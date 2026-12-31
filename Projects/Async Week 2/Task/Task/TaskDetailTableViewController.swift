//
//  TaskDetailTableViewController.swift
//  Task
//
//  Created by mac-admin on 4/14/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit

class TaskDetailTableViewController: UITableViewController {

    @IBOutlet weak var notesTextView: UIView!
    @IBOutlet weak var dueTextField: UITextField!
    @IBOutlet weak var nameTextField: UITextField!
    
    var task: Task?
    
    override func viewDidLoad() {
        super.viewDidLoad()

       
    }
    
    
    func updateWithTask(task: Task) {
        self.task = task
        
        title = task.name
        
        nameTextField.text = task.name
        
        if let due = 
        
    }

   }
