//
//  ViewController.swift
//  AppleViewControllers
//
//  Created by mac-admin on 2/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

import UIKit
import MessageUI
import SafariServices

class ViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate, MFMailComposeViewControllerDelegate  {
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    
    }
    
    @IBAction func cameraButtonSelected(sender: AnyObject) {
        
        let imagePicker = UIImagePickerController()
        
        imagePicker.delegate = self
        
        let alert = UIAlertController(title: "Select Photo Option", message: nil, preferredStyle: .ActionSheet)
        
        if UIImagePickerController.isSourceTypeAvailable(.PhotoLibrary){
            alert.addAction(UIAlertAction(title: "Camera Roll", style: .Default, handler: { (_) -> Void in
                imagePicker.sourceType = .PhotoLibrary
                self.presentViewController(imagePicker, animated: true, completion: nil)
                
            }))
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .Cancel, handler: nil))

        self.presentViewController(alert, animated: true, completion: nil)
        
        
    }

    @IBAction func mailButtonSelected(sender: AnyObject) {
        
        if (MFMailComposeViewController.canSendMail()) {
            let mailComposer = MFMailComposeViewController()
            mailComposer.mailComposeDelegate = self
            
            mailComposer.setSubject("Hey Nathan")
            mailComposer.setMessageBody("Is the mic on", isHTML: false)
            
            self.presentViewController(mailComposer, animated: true, completion: nil)
        }
        
    }
    
    @IBAction func activityButtonSelected(sender: AnyObject) {
        
        let activity = UIActivityViewController(activityItems: [UIActivityTypeMail], applicationActivities: [])
        
        self.presentViewController(activity, animated: true, completion: nil)
    }
    
    @IBAction func webButtonSelected(sender: AnyObject) {
        let svc = SFSafariViewController(URL: NSURL(string: "https://www.google.com")!)
        self.presentViewController(svc, animated: true, completion: nil)
    }
    

}

