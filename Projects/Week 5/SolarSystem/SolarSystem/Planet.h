//
//  Planet.h
//  SolarSystem
//
//  Created by mac-admin on 3/2/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Planet : NSObject

- (instancetype)initWithName: (NSString *)name diameter:(NSInteger)diameter dayLength: (NSInteger)dayLength millionsKMsFromSun:(float)millionsKMsFromSun;

@property (nonatomic, copy, readonly) NSString *name;
@property (nonatomic, copy, readonly) NSString *imageName;
@property (nonatomic, readonly) NSInteger diameter;
@property (nonatomic, readonly) float dayLength;
@property (nonatomic, readonly) float millionKMsFromSun;


@end
