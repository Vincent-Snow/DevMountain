//
//  Entry.m
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "Entry.h"

@implementation Entry

-(instancetype)initWithTitle:(NSString *)title bodyText:(NSString *)bodyText
{
    self = [super init];
    
    if (self) {
        self.bodyText = bodyText;
        self.title = title;
    }
    return self;
}


@end
