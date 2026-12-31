//
//  Playlist.m
//  PlaylistInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import "Playlist.h"

@implementation Playlist

-(instancetype)initWithName:(NSString *)name songs:(NSMutableArray *)songs
{
    self = [super init];
    if (self) {
        self.name = name;
        self.songs = songs;
    }
    return self;
}

@end
