//
//  Entry.h
//  JournalObjC
//
//  Created by mac-admin on 3/3/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>

static NSString * const TitleKey;

@interface Entry : NSObject

@property (strong, nonatomic) NSString *title;
@property (strong, nonatomic) NSString *text;
@property (strong, nonatomic) NSDate *timeStamp;

@property (copy, nonatomic) NSDictionary *dictionaryCopy;

- (instancetype) initWithTitle: (NSString *)title text:(NSString *)text timeStamp:(NSDate *)timeStamp;
- (instancetype) initWithDictionary:(NSDictionary *)dictionary;

@end
