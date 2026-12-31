//
//  EntryController.h
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Entry.h"

@interface EntryController : NSObject

@property (strong, nonatomic) NSMutableArray *entries;

-(void) addEntry:(Entry *)entry;
-(void) deleteEntry:(Entry *)entry;

+(EntryController *) sharedInstance;

-(instancetype) init;

@end
