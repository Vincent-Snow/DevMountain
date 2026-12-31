//
//  TaskController.swift
//  Task
//
//  Created by mac-admin on 2/11/16.
//  Copyright © 2016 DevMountain. All rights reserved.
//

import Foundation

class TaskController {
    
    private let taskKey = "tasks"
    
    static let sharedInstance = TaskController()
    
    init() {
        tasks = []
    loadFromPersistentStorage()
    
        
    }
    
    var tasks: [Task]
    var completedTasks: [Task] {
        return tasks.filter({$0.isComplete.boolValue})
    }
    
    var imcompleteTasks: [Task] {
        return tasks.filter({!$0.isComplete.boolValue})
    }
    
    var mockTasks: [Task] {
        
       let taskList = [Task(name: "Vince", notes: nil, due: nil, isComplete: true),
            Task(name: "Kanye", notes: nil, due: nil, isComplete: false),
            Task(name: "Jimmy Fallon", notes: nil, due: nil, isComplete: true)
        ]
        return taskList
    }
    
    func saveToPersistentStorage() {
        
        NSKeyedArchiver.archiveRootObject(self.tasks, toFile: self.filePath(taskKey))
    }
    
    func loadFromPersistentStorage() {
        
        let unarchivedTasks = NSKeyedUnarchiver.unarchiveObjectWithFile(self.filePath(taskKey))
        
        if let tasks = unarchivedTasks as? [Task]{
            self.tasks = tasks 
        }
    }
    
    
    func filePath(key: String) -> String {
        let directorySearchResults = NSSearchPathForDirectoriesInDomains(NSSearchPathDirectory.DocumentDirectory,NSSearchPathDomainMask.AllDomainsMask, true)
        let documentsPath: AnyObject = directorySearchResults[0]
        let taskPath = documentsPath.stringByAppendingString("/\(key).plist")
        
        return taskPath
    }
    
    func addTask(task: Task) {
        self.tasks.append(task)
        saveToPersistentStorage()
    }
    
    func removeTask(task: Task) {
        if let taskIndex = tasks.indexOf(task) {
            tasks.removeAtIndex(taskIndex)
        }
        saveToPersistentStorage()
        
    }
    
    
}