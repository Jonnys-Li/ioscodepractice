//
//  LBWGCHallTableViewController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWGCHallTableViewController.h"
#import "LBWCover.h"
@interface LBWGCHallTableViewController ()

@end

@implementation LBWGCHallTableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBtn];
////1.设置左侧导航条按钮，但是只有图标，所以得自定义按钮
//    self.navigationItem.leftBarButtonItem=[[UIBarButtonItem alloc]initWithImage:[UIImage systemImageNamed:@"gift.fill"] style:UIBarButtonItemStylePlain target:self action:@selector(leftButtonOnClick)];
    
}
-(void)leftButtonOnClick
{
    //1.弹出蒙版,占据整个屏幕,不允许与用户交互
    //自定义一个蒙版
    [LBWCover show];
    //2.弹出一个pop菜单
  
}
-(void)setupBtn
{
    //1.创建一个自定义按钮
    UIButton *leftBtn=[UIButton buttonWithType:UIButtonTypeCustom];
    //2.配置图片（使用系统图标）
    UIImage *image=[UIImage systemImageNamed:@"gift.fill"];
    [leftBtn setImage:image forState:UIControlStateNormal];
    //3.配置文字
    [leftBtn setTitle:@"活动!" forState:UIControlStateNormal];
    [leftBtn setTitleColor:[UIColor redColor] forState:UIControlStateNormal];
    leftBtn.titleLabel.font=[UIFont systemFontOfSize:16];
    
    //4.配置间距
    if (@available (iOS 15.0, *)) {
        UIButtonConfiguration *config=[UIButtonConfiguration plainButtonConfiguration];
        config.image=image;
        config.title=@"活动";
        config.imagePadding=5;
        config.baseBackgroundColor=[UIColor whiteColor];
        leftBtn.configuration=config;
    }else
    {
        [leftBtn setImage:image forState:UIControlStateNormal];
        [leftBtn setTitle:@"活动" forState:UIControlStateNormal];
        [leftBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        
        leftBtn.imageEdgeInsets=UIEdgeInsetsMake(0, -5, 0, 0);
        leftBtn.titleEdgeInsets=UIEdgeInsetsMake(0, 5, 0, 0);
        [leftBtn sizeToFit];
        
    }

    //5.添加点击事件
    [leftBtn addTarget:self action:@selector(leftButtonOnClick) forControlEvents:UIControlEventTouchUpInside];
//6.包装成UIBarButtonItem
    self.navigationItem.leftBarButtonItem=[[UIBarButtonItem alloc]initWithCustomView:leftBtn];
}
@end
