//
//  Entry.h
//  Journal-C
//
//  Created by mac-admin on 3/3/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Entry : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *bodyText;
@property (nonatomic, copy) NSDate *timeStamp;

-(instancetype) initWithTitle: (NSString *)title bodyText:(NSString *)bodyText timeStamp:(NSDate *)timeStamp;

@end
