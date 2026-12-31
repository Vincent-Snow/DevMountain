//
//  ViewController.m
//  StretchProblem3.21.16
//
//  Created by mac-admin on 3/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "ViewController.h"

@interface ViewController ()


@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self DevMtn:100];

        
    
}

- (void)DevMtn:(int)x {
    
    
    for (int i = 1; i <= x; i = i + 1)
    {
        if(i % 3 == 0 && i % 5 == 0)
        {
            NSLog(@"DevMtn");
        }
        else if(i % 5 == 0)
        {
            NSLog(@"Mtn");
        }
        else if(i % 3 == 0)
        {
            NSLog(@"Dev");
        }
        else
        {
            NSLog(@"%i", i);
        }
    }
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end
