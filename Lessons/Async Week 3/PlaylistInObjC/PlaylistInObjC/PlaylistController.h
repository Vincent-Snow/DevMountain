//
//  PlaylistController.h
//  PlaylistInObjC
//
//  Created by mac-admin on 4/21/16.
//  Copyright © 2016 Vints. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Song.h"
#import "Playlist.h"

@interface PlaylistController : NSObject

@property (strong, nonatomic) NSMutableArray *playlists;

-(void)createPlaylistWithTitle:(NSString *)title;
-(void)addSongWithTitle:(NSString *)title andArtist:(NSString*) artist toPlaylist:(Playlist *)playlist;
-(void)deleteSong:(Song *)song fromPlaylist:(Playlist *)playlist;
-(void)deletePlaylist:(Playlist *)playlist;

+(PlaylistController *)sharedInstance;

-(instancetype)init;


@end
