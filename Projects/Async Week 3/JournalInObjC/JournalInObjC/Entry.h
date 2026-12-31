//
//  Entry.h
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Entry : NSObject

@property (strong, nonatomic) NSString *title;
@property (strong, nonatomic) NSString *bodyText;

-initWithTitle: (NSString *)title bodyText:(NSString *)bodyText;

@end
