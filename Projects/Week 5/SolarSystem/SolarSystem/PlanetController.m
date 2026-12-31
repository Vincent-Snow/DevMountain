//
//  PlanetController.m
//  SolarSystem
//
//  Created by mac-admin on 3/2/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "PlanetController.h"
#import "Planet.h"

@implementation PlanetController

+ (NSArray *)planets
{
    Planet *mercury = [[Planet alloc] initWithName: @"Mercury" diameter: 4879 dayLength: 4222.6 millionsKMsFromSun: 57.9];
    Planet *venus = [[Planet alloc] initWithName: @"Venus" diameter: 12104 dayLength: 2802 millionsKMsFromSun: 108.2];
    Planet *earth = [[Planet alloc] initWithName: @"earth" diameter: 12576 dayLength: 24 millionsKMsFromSun: 149.6];
   
    return @[mercury, venus, earth];
}

@end
