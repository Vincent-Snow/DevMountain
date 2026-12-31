//
//  Student.m
//  ObjectiveCPractice
//
//  Created by mac-admin on 3/3/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Student.h"

@interface Student ()


@end

@implementation Student

-(instancetype) initWithName:(NSString *)name age:(NSString *)age
{
    self = [super init];
    if (self) {
        _name = name;
        _age = age;
    }
    return self;
}

@end