//
//  LBWFriendTrendViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "LBWFriendTrendViewController.h"
#import "UIBarButtonItem+LBWItem.h"

@interface LBWFriendTrendViewController ()

@end

@implementation LBWFriendTrendViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.leftBarButtonItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"person.badge.plus"] highImage:[UIImage systemImageNamed:@"person.fill.badge.plus"] Target:self action:@selector(playClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.title=@"我的关注";

}

-(void)playClick
{
    NSLog(@"%s",__func__);
}
@end
