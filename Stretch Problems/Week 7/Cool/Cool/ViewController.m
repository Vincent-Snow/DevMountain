//
//  ViewController.m
//  StretchProblem3.24.16
//
//  Created by mac-admin on 3/24/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "ViewController.h"

@interface ViewController ()

@property NSMutableArray *cool = [@1, @3, @4, @5, @6, @7];

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self reversedArray:];
    //NSLog(reversedArray);
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (NSArray *)reversedArray: (NSArray *) originalArray {
    
    NSArray *backwardsArray = [[originalArray reverseObjectEnumerator] allObjects];
    
    return backwardsArray;
}

@end
