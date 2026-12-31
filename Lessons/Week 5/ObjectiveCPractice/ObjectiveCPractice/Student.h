//
//  Student.h
//  ObjectiveCPractice
//
//  Created by mac-admin on 3/3/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>
//#ifndef Student_h
//#define Student_h

@interface Student : NSObject

@property (copy, nonatomic) NSString *name;
@property (copy, nonatomic) NSString *age;

- (instancetype)initWithName:(NSString *)name age:(NSString *)age;
@end


//#endif /* Student_h */
