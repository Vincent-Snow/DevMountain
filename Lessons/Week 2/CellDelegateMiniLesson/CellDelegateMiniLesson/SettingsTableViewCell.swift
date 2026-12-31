//
//  SettingsTableViewCell.swift
//  CellDelegateMiniLesson
//
//  Created by mac-admin on 2/12/16.
//  Copyright © 2016 Jordan Nelson. All rights reserved.
//

import UIKit

class SettingsTableViewCell: UITableViewCell {
    
    weak var delegate: SettingsCellDelegate?
    
    @IBOutlet weak var settingsImage: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var isSetSwitch: UISwitch!


    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func switchTapped(sender: UISwitch) {
        delegate?.settingsCellSwitchTapped(self)
    }

}

protocol SettingsCellDelegate: class {
    func settingsCellSwitchTapped(sender: SettingsTableViewCell)
    
}

extension SettingsTableViewCell {
    
    // Updating Cell's UI according to its setting
    func updateCellWithSettings(setting: Setting) {
        if let image = setting.image {
            settingsImage.image = image
        }
        nameLabel.text = setting.name
        isSetSwitch.on = setting.isSet
        
        
    }
}
