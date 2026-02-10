//
//  LBWNewViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "LBWNewViewController.h"
#import "UIBarButtonItem+LBWItem.h"
#import "LBWSubTagTableViewController.h"
@interface LBWNewViewController ()

@end

@implementation LBWNewViewController
#pragma mark-设置导航栏
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.leftBarButtonItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"list.bullet"] highImage:[UIImage systemImageNamed:@"list.bullet.circle.fill"] Target:self action:@selector(tagClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.titleView=[[UIImageView alloc]initWithImage:[UIImage imageNamed:@"TitleLabel"] highlightedImage:[UIImage systemImageNamed:@"TitleLabel"]];
    

}
#pragma mark- 点击订阅标签调用
-(void)tagClick
{
    //进入推荐标签界面
    LBWSubTagTableViewController *subTag=[[LBWSubTagTableViewController alloc]init];
    [self.navigationController pushViewController:subTag animated:YES];
}
@end
