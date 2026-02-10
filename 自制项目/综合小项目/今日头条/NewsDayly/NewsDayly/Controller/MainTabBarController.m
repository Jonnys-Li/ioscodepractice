//
//  MainTabBarController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//
#import "HomeViewController.h"
#import "MainTabBarController.h"
#import "VedioViewController.h"
#import "ShopViewController.h"
#import "MineViewController.h"
@interface MainTabBarController ()

@end

@implementation MainTabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
    
 //设置子界面
    [self setupChildViewControllers];
    
    [self customizeAppearance];
    
    
}
-(void)setupChildViewControllers
{
  

    // 1. 首页模块
    HomeViewController *homeVC = [[HomeViewController alloc] init];
    homeVC.title=@"首页";
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:homeVC];
    
    // 加载并缩放图片，同时设置渲染模式为 AlwaysOriginal（防止变纯红）
    UIImage *homeImg = [UIImage imageNamed:@"home_icon"];
    homeImg = [self resizeImage:homeImg toMaxDimension:28];
    
    nav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"首页" image:homeImg tag:0];
    nav.tabBarItem.selectedImage = homeImg;

    // 2. 视频模块
    VedioViewController *videoVC = [[VedioViewController alloc] init];
    videoVC.view.backgroundColor = [UIColor whiteColor];
    videoVC.title = @"视频";
    UINavigationController *videoNav = [[UINavigationController alloc] initWithRootViewController:videoVC];
    
    UIImage *videoImg = [UIImage systemImageNamed:@"video.fill"];
    videoImg = [self resizeImage:videoImg toMaxDimension:28];
    
    videoNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"视频" image:videoImg tag:1];
    videoNav.tabBarItem.selectedImage = videoImg;
    //3.商城模块
    ShopViewController *shopVC=[[ShopViewController alloc]init];
    shopVC.view.backgroundColor=[UIColor whiteColor];
    shopVC.title=@"商城";
    UINavigationController *shopNav=[[UINavigationController alloc]initWithRootViewController:shopVC];
    UIImage *shopImg=[UIImage systemImageNamed:@"gift.fill"];
    shopImg=[self resizeImage:shopImg toMaxDimension:28];
    shopNav.tabBarItem=[[UITabBarItem alloc]initWithTitle:@"商城" image:shopImg tag:2];
    shopNav.tabBarItem.selectedImage=shopImg;
    
    
    //4.我的模块
    MineViewController *mineVC=[[MineViewController alloc]init];
    mineVC.view.backgroundColor=[UIColor whiteColor];
    mineVC.title=@"我的";
    UINavigationController *mineNav=[[UINavigationController alloc]initWithRootViewController:mineVC];
    UIImage *mineImg=[UIImage systemImageNamed:@"person.fill"];
    mineImg=[self resizeImage:mineImg toMaxDimension:28];
    mineNav.tabBarItem=[[UITabBarItem alloc]initWithTitle:@"我的" image:mineImg tag:3];
    mineNav.tabBarItem.selectedImage=mineImg;

    self.viewControllers = @[nav, videoNav,shopNav,mineNav];
}

-(void)customizeAppearance {
    
    // 设置选中颜色
       self.tabBar.tintColor = [UIColor redColor];
       
       // 创建经典样式的 TabBar 外观设置（不悬浮）
       if (@available(iOS 13.0, *)) {
           UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
           // 使用 configureWithOpaqueBackground 而不是 configureWithDefaultBackground
           // 这样可以禁用 iOS 15+ 的悬浮胶囊样式
           [appearance configureWithOpaqueBackground];
           appearance.backgroundColor = [UIColor whiteColor];
           
           // 移除阴影，确保是经典样式
           appearance.shadowColor = [UIColor clearColor];
           
           // 设置标准外观和滚动边缘外观为相同，保持一致性
           self.tabBar.standardAppearance = appearance;
           if (@available(iOS 15.0, *)) {
               self.tabBar.scrollEdgeAppearance = appearance;
           }
       } else {
           // iOS 13 以下直接设置背景色
           self.tabBar.barTintColor = [UIColor whiteColor];
       }
//    // 设置选中颜色
//    self.tabBar.tintColor = [UIColor redColor];
//    
//    // 创建现代样式的 TabBar 外观设置
//    UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
//    [appearance configureWithDefaultBackground];
//    appearance.backgroundColor = [UIColor whiteColor];
//    self.tabBar.standardAppearance = appearance;
//    self.tabBar.scrollEdgeAppearance = appearance;
    
}
//图片太大了需要等比例缩小
- (UIImage *)resizeImage:(UIImage *)image toMaxDimension:(CGFloat)maxDimension {
    CGFloat width = image.size.width;
    CGFloat height = image.size.height;
    CGFloat aspectRatio = width / height;
    
    CGSize newSize;
    if (width > height) {
        // 横向图片，以宽为准
        newSize = CGSizeMake(maxDimension, maxDimension / aspectRatio);
    } else {
        // 纵向图片，以高为准
        newSize = CGSizeMake(maxDimension * aspectRatio, maxDimension);
    }
    
    UIGraphicsBeginImageContextWithOptions(newSize, NO, 0.0);
    [image drawInRect:CGRectMake(0, 0, newSize.width, newSize.height)];
    UIImage *newImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return newImage;
}
@end
