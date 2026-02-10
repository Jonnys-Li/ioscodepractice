//
//  LBWTabBarController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.

#import "LBWTabBarController.h"
#import "LBWGCHallTableViewController.h"
#import "LBWGCArenaController.h"
#import "LBWGCDisCoverTableViewController.h"
#import "LBWGCHistoryTableViewController.h"
#import "LBWMyLotteryViewController.h"
#import "LBWGVNavgationController.h"
@interface LBWTabBarController ()

@end

@implementation LBWTabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
//1.添加子控件
    [self setupAllchildViewController];
}
-(void)setupAllchildViewController
{
    /**
     当贴图不符合tabbar要求的时候怎么办？
     ——>自定义就好了
     1.tabBar UIView
     2.UIButton
     3.用selectedIndex切换子控制器
     来手动制作一个tabbar
     */
    
    //1.购彩大厅
    // tabBar 模型，对应自控制器的tabBarItem决定
    LBWGCHallTableViewController *hall=[[LBWGCHallTableViewController alloc]init];
    hall.view.backgroundColor=[UIColor yellowColor];
    [self setupOneChildViewController:hall image:[UIImage systemImageNamed:@"house"] selImage:[UIImage systemImageNamed:@"house.fill"]title:@"购彩大厅" ];
    hall.tabBarItem.title=@"购彩大厅";
    
    
    //2.竞技场
    LBWGCArenaController *arena=[[LBWGCArenaController alloc]init];
    arena.view.backgroundColor=[UIColor greenColor];
    [self addChildViewController:arena];
    [self setupOneChildViewController:arena image:[UIImage systemImageNamed:@"bitcoinsign.circle"] selImage:[UIImage systemImageNamed:@"bitcoinsign.circle.fill"]title:@"竞技场"];
    arena.tabBarItem.title=@"竞技场";
    //3.发现
    LBWGCDisCoverTableViewController *discover=[[LBWGCDisCoverTableViewController alloc]init];
    discover.view.backgroundColor=[UIColor orangeColor];
    [self setupOneChildViewController:discover image:[UIImage systemImageNamed:@"camera"] selImage:[UIImage systemImageNamed:@"camera.shutter.button.fill"]title:@"发现"];
    discover.tabBarItem.title=@"发现";
    
    //4.开奖信息
    LBWGCHistoryTableViewController *history=[[LBWGCHistoryTableViewController alloc]init];
    history.view.backgroundColor=[UIColor blueColor];
    [self setupOneChildViewController:history image:[UIImage systemImageNamed:@"clock"] selImage:[UIImage systemImageNamed:@"clock.fill"]title:@"开奖信息"];
    history.tabBarItem.title=@"开奖信息";
 
    //5.我的彩票
    LBWMyLotteryViewController *my=[[LBWMyLotteryViewController alloc]init];
    [self setupOneChildViewController:my image:[UIImage systemImageNamed:@"person"] selImage:[UIImage systemImageNamed:@"person.fill"]title:@"我的彩票"];
    my.tabBarItem.title=@"我的彩票";
    
}
-(void)setupOneChildViewController:(UIViewController *)vc image:(UIImage *)image selImage:(UIImage *)selImage title:(NSString *)title
{
    //包装成导航控制器
   // 1.创建导航控制器
    LBWGVNavgationController *Nav=[[LBWGVNavgationController alloc]initWithRootViewController:vc];
    [self addChildViewController:Nav];
    //导航控制器内容由栈顶控制器决定
    vc.navigationItem.title=title;

    //4.设置内容
    vc.navigationItem.title=title;//导航栏名字
    vc.tabBarItem.title=title;//tabbar的标题
    vc.tabBarItem.image=image;
    vc.tabBarItem.selectedImage=selImage;
    
}

@end
