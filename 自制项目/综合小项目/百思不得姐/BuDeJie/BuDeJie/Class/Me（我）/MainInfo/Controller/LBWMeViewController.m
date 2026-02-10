//
//  LBWMeViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "LBWMeViewController.h"
#import "UIBarButtonItem+LBWItem.h"

#import "LBWSettingTableViewController.h"
@interface LBWMeViewController ()

@end

@implementation LBWMeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setBarButtonItem];
   
}
-(void)setBarButtonItem
{
    //夜间模式
    UIBarButtonItem *nightItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"moon.zzz"] selImage:[UIImage systemImageNamed:@"moon.zzz.fill"] Target:self action:@selector(MeNight:) forControlEvents:UIControlEventTouchUpInside];
    //设置按钮highImage
   UIBarButtonItem *settingItem=[UIBarButtonItem itemWithImage:[UIImage systemImageNamed:@"gearshape"] highImage:[UIImage systemImageNamed:@"gearshape.fill"] Target:self action:@selector(MeSetting) forControlEvents:UIControlEventTouchUpInside];

    self.navigationItem.rightBarButtonItems=@[settingItem,nightItem];
    
    self.navigationItem.title=@"我的";
    
}
-(void)MeSetting
{
    //跳转到设置界面
    LBWSettingTableViewController *settingVC=[[LBWSettingTableViewController alloc]init];
    settingVC.hidesBottomBarWhenPushed=YES;
    [self.navigationController pushViewController:settingVC animated:YES];

}
-(void)MeNight:(UIButton*)button
{
    button.selected=!button.selected;
}


@end
