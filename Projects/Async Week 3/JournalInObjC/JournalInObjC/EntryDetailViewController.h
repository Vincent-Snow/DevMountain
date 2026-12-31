//
//  EntryDetailViewController.h
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Entry.h"

@interface EntryDetailViewController : UIViewController

@property (strong, nonatomic) Entry *entry;

-(void) updateWithEntry:(Entry *)entry;
-(instancetype)init;

@end
