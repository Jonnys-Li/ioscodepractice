//
//  ViewController.m
//  UIView_func
//
//  Created by zjs on 2025/12/19.
//

#import "ViewController.h"

@interface ViewController ()
//把红色的view拖进来
@property (weak, nonatomic) IBOutlet UIView *Redview;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //根据Redview tag拿到对应的view,然后与Redview相关的代码就可以不用加self.方法，但是由于有多余的连线，没办法直接运行
    UIView *Redview=[self.view viewWithTag:1];
    //如何用代码添加一个UISwitch？
    //1.1：创建UISwitch对象
    UISwitch *sw=[[UISwitch alloc]init];
    //1.2：加到控制器的view中(调用addSubview方法)
    [self.view addSubview:sw];
    //发现Switch被加载到了左上角（因为我们没有传入位置信息，所以默认左上角）
    // Do any additional setup after loading the view.
    //1.3为了将一个Switch传入红色的view，再次创建一个Switch对象
    UISwitch *sw1 = [[UISwitch alloc]init];
    //1.4加载到红色的view
    [Redview addSubview:sw1];
    //1.5创建一个选项卡对象
    UISegmentedControl *sg=[[UISegmentedControl alloc]initWithItems:@[@"hhhhhhhh",@"哈哈",@"嘻嘻"]];
    //1.6加载到红色的view(发现和之前的Switch位置重合了)
    [Redview addSubview:sg];
    //1.7解决方案：移除
    [sg removeFromSuperview];
}


@end
