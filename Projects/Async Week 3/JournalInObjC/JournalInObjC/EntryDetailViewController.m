//
//  EntryDetailViewController.m
//  JournalInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "EntryDetailViewController.h"
#import "EntryController.h"

@interface EntryDetailViewController ()
@property (weak, nonatomic) IBOutlet UITextField *titleTextField;
@property (weak, nonatomic) IBOutlet UITextView *bodyTextView;

@end

@implementation EntryDetailViewController

-(instancetype)init {
    self = [super init];
    if (self) {
        self.entry = [[Entry alloc] init];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

-(void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:true];
    
}


- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)saveButtonTapped:(id)sender {

    Entry *newEntry = [[Entry alloc] initWithTitle:_titleTextField.text bodyText:_bodyTextView.text];
    [[EntryController sharedInstance]addEntry:newEntry];
    [self.navigationController popViewControllerAnimated:true];
}

- (IBAction)clearButtonTapped:(id)sender {
}


-(void)updateWithEntry:(Entry *)entry{
    self.entry = entry;
    self.titleTextField.text = entry.title;
    self.bodyTextView.text = entry.bodyText;
}
/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
