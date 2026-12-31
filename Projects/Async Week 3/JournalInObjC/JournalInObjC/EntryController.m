//
//  EntryController.m
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "EntryController.h"


@implementation EntryController

-(instancetype)init
{
    self = [super init];
    if (self) {
        self.entries = [[NSMutableArray alloc] init];
    }
    return self;
}

+ (EntryController *)sharedInstance
{
    static EntryController *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [EntryController new];
    });
    return sharedInstance;
}

-(void)addEntry:(Entry *)entry
{
       [self.entries addObject:entry];
}

-(void)deleteEntry:(Entry *)entry
{
    [self.entries removeObject:entry];
}



@end
