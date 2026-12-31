//
//  PlaylistDetailTableViewController.h
//  PlaylistInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Playlist.h"

@interface PlaylistDetailTableViewController : UITableViewController

@property (strong, nonatomic) Playlist *playlist;

@end
