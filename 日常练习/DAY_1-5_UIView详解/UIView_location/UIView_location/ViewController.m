//
//  ViewController.m
//  UIView_location
//
//  Created by zjs on 2025/12/19.
//

#import "ViewController.h"

@interface ViewController ()
@property (nonatomic,weak)UILabel *label;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //创建UILabel对象
    UILabel *label=[[UILabel alloc]init];
    //设置frame
    label.frame=CGRectMake(200, 200, 100, 100);
    label.backgroundColor=[UIColor yellowColor];
    //添加到控制器view中
    [self.view addSubview:label];
    self.label=label;
    // Do any additional setup after loading the view.
}
-(IBAction)bounds{
    //改变尺寸（iOS9以后 ， 中心点不变，向四周延伸）
    self.label.bounds=CGRectMake(0, 0, 200, 200);
}
//改变位置
-(IBAction)center{
   // self.label.center=CGPointMake(100,100);
    //显示在最中间--需要拿到父控件的高度和宽度各一半
    self.label.center=CGPointMake(self.view.frame.size.width*0.5, self.view.frame.size.height*0.5);
}
- (IBAction)ChangeSizeAndFrame{
    //方式1
    self.label.frame=CGRectMake(200, 100, 100, 60);
    //方式2
    //结构体是值传递，不是地址传递
    CGRect frame=self.label.frame;
    frame.origin.x +=100;//改变x值
    self.label.frame=frame;
}
@end
