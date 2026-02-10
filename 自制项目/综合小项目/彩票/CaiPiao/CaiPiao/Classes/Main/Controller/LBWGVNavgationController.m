//
//  LBWGVNavgationController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWGVNavgationController.h"

@interface LBWGVNavgationController ()

@end

@implementation LBWGVNavgationController
//解决在viewdidload中被调用多次的问题
/**load也是只调用一次，将当前类加载进**内存**，放在代码区*/
+(void)load{
    //因为load的调用比main还早，所以在这里写的代码需要手动释放内存，所以不能在这里写代码
}
//用于初始化这个类，只用调用一次
+(void)initialize{
    //1.获取所有的导航条标志
    //appearance是一个协议，只要遵守了这个协议都有这个方法
    //1.获取全局导航条的appearance代理
    //self== [LBWGVNavgationController class]
   UINavigationBar *bar= [UINavigationBar appearanceWhenContainedInInstancesOfClasses:@[[self class]]];
    //2.配置Appearance实例
    UINavigationBarAppearance *appearance=[[UINavigationBarAppearance alloc]init];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor=[UIColor orangeColor];
    appearance.shadowColor=[UIColor clearColor];
    NSMutableDictionary *Mdict=[NSMutableDictionary dictionary];
    Mdict[NSFontAttributeName]=[UIFont systemFontOfSize:25];
    Mdict[NSForegroundColorAttributeName]=[UIColor whiteColor];
   //使用appearance就必须用appearance来配置外观
    appearance.titleTextAttributes=Mdict;
    //3.创建并运用Appearance
    bar.standardAppearance=appearance;
    bar.scrollEdgeAppearance=appearance;
    
}
- (void)viewDidLoad {
    [super viewDidLoad];


}
@end
