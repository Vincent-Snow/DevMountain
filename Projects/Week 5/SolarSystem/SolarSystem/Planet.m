//
//  Planet.m
//  SolarSystem
//
//  Created by mac-admin on 3/2/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "Planet.h"

@implementation Planet

- (instancetype)initWithName:(NSString *)name diameter:(NSInteger)diameter dayLength:(NSInteger)dayLength millionsKMsFromSun:(float)millionsKMsFromSun
{
    self = [super init];
    if (self) {
        _name = [name copy];
        _imageName = [name lowercaseString];
        _diameter = diameter;
        _dayLength = dayLength;
        _millionKMsFromSun = millionsKMsFromSun;
    }
    return self;
}


@end
