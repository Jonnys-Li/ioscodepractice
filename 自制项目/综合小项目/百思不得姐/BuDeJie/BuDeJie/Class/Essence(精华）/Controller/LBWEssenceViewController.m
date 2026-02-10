//
//  LBWEssenceViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "LBWEssenceViewController.h"
#import "UIBarButtonItem+LBWItem.h"

@interface LBWEssenceViewController ()

@end

@implementation LBWEssenceViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor lightGrayColor];
    //设置导航条
    [self setupTarBar];

    
}
-(void)setupTarBar

{
    //左边按钮
//右边按钮
    self.navigationItem.leftBarButtonItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"play"] highImage:[UIImage systemImageNamed:@"paly.fill"] Target:self action:@selector(playClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.titleView=[[UIImageView alloc]initWithImage:[UIImage imageNamed:@"TitleLabel"] highlightedImage:[UIImage systemImageNamed:@"TitleLabel"]];
    self.navigationItem.rightBarButtonItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"house"] highImage:[UIImage systemImageNamed:@"house.fill"] Target:nil action:nil forControlEvents:UIControlEventTouchUpInside];

}

-(void)playClick
{
    NSLog(@"%s",__func__);
}

@end
