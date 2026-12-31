//
//  ViewController.m
//  StretchProblemPt2.3.25.16
//
//  Created by mac-admin on 3/25/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
 
    [self printNumbers:2 :100];
}

- (void) printNumbers: (int)x :(int)y {
    for (int i = 0; i < y; i ++) {
        if (i % x == 0) {
            printf("%i ", i);
        }
    }
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
