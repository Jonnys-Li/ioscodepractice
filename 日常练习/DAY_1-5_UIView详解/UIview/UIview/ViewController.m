//
//  ViewController.m
//  UIview
//
//  Created by zjs on 2025/12/18.
//

#import "ViewController.h"

@interface ViewController ()
//绿色的view
@property (weak, nonatomic) IBOutlet UIView *greenview;

@end

@implementation ViewController
-(void)loadView{
    [super loadView];
    NSLog(@"%s",__func__);
}

/**
 1.系统调用
 2.控制器的view加载完毕时候调用
 3.控件的初始化，数据的初始化（懒加载）
 */
- (void)viewDidLoad {
    [super viewDidLoad];
    //1.1查看绿色的view的父控件和控制器的view，看两者是否是一样的
    NSLog(@"绿色的view的父控件：%@--------控制器的view：%@",self.greenview.superview,self.view);
    //1.2  查看绿色的view的子控件
    NSLog(@"%@",self.greenview.subviews);
    // 1.3查看控制器view的子控件
    NSLog(@"%@",self.view.subviews);
    
}

-(void)didReceiveMemoryWarning{
    [super didReceiveMemoryWarning];
    
}
/**
 1.系统调用
 2.当控制器接收到内存警告时调用
 3.去除一些不必要的内存，去除耗时的内存
 */
@end
