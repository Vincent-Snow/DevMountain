//
//  Entry.m
//  JournalObjC
//
//  Created by mac-admin on 3/3/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "Entry.h"

static NSString * const TitleKey = @"title";
static NSString * const TextKey = @"text";
static NSString * const TimestampKey = @"timeStamp";

@implementation Entry

- (instancetype) initWithTitle: (NSString *)title text:(NSString *)text timeStamp:(NSDate *)timeStamp
{
    self = [super init];
    if (self) {
        _title = title;
        _text = text;
        _timeStamp = timeStamp;
        
    }
    return self;
}

- (instancetype) initWithDictionary:(NSDictionary *)dictionary
{
    self = [super init];
    if (self) {
        _title = dictionary[TitleKey];
        _text = dictionary[TextKey];
        _timeStamp = dictionary[TimestampKey];
    }
    return self;
}

- (void)setTitle:(NSString *)title
{
    _title = title;
}

- (NSDictionary *)dictionaryCopy {
    
    return @{TitleKey: self.title,
             TextKey: self.text,
             TimestampKey: self.timeStamp
             };
}

@end
