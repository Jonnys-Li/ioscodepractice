//
//  LifecycleDemoController.m
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//

#import "LifecycleDemoController.h"
/*
 视图控制器的生命周期：
 1. UIViewController 生命周期方法
 - `loadView` - 创建视图层次结构（如果只是用代码创建视图的话）
 - `viewDidLoad:` - 视图加载完成，且只调用一次
 - `viewWillAppear:` - 视图即将出现
 - `ViewDidAppear:` - 视图即将消失
 - `viewDidDisappear:` - 视图已经消失
 
 
 2.用途：
 - viewDidLoad：
    - ** 调用时机** ：视图加载完成后，只调用一次
    - ** 用途 ** ： 初始化数据，设置UI，注册通知
- viewWillAppear：
    - ** 调用时机 ** ：视图即将显示到屏幕上
    - ** 用途 ** ：刷新数据，开始动画，显示导航栏
    - **特点**；每次显示都会调用
- viewDidAppear：
    - **调用时机** ： 视图已经完全显示
    - ** 用途**：开始网络请求，买点统计，启动定时器
    - **特点** ：每次显示都会调用
- viewWillDisappear：
    - ** 调用时机 ** ：视图即将消失
    - ** 用途 ** ：保存数据，停止动画 ，暂停定时器
- viewDidDisappear
    - 时机：视图已经完全消失
    - 用途：清理资源，停止网络请求
 
 
 3.loadView的作用场景是？什么时候需要重写？
 - **作用** ：创建视图层次结构
 - **默认行为** ：从storyBoard 或者xib加载视图
 - **重写场景** ：
    - 完全使用代码创建视图
    - 需要自定义视图创建逻辑
    - 不适用xib等
 */
@interface LifecycleDemoController ()
@property (nonatomic ,strong) UILabel *logLabel;
@property (nonatomic ,strong) UIScrollView * scrollView;
@property (nonatomic ,strong) NSMutableString *logText;
@end

@implementation LifecycleDemoController

-(void)loadView
{
    [super loadView];
    [self log:@"loadView"];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    [self log:@"viewDidLoad"];
    
    self.title=@"生命周期演示";
    self.view.backgroundColor=[UIColor whiteColor];
    
    self.logText=[NSMutableString string];
    [self setupUI];
}

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:YES];
    [self log:[NSString stringWithFormat:@"viewWillAppear: %d",animated]];
}
-(void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:YES];
    [self log:[NSString stringWithFormat:@"viewDidAppear: %d", animated]];
}
-(void) viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:YES];
    [self log:[NSString stringWithFormat:@"viewWillDisAppear : %d",animated]];
    
}
-(void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:YES];
    [self log:[NSString stringWithFormat:@"viewDidDisappear : %d",animated]];
}
-(void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    [self log:@"didReceiveMemoryWarning"];
    
}
-(void)dealloc
{
    [self log:@"dealloc"];
}

-(void)setupUI
{
    //1.创建ScrollerView
    self.scrollView=[[UIScrollView alloc]initWithFrame:self.view.bounds];
    [self.view addSubview:self.scrollView];
    
    //2.创建一个日志Label
    self.logLabel=[[UILabel alloc]init];
    self.logLabel.numberOfLines=0;
    self.logLabel.font=[UIFont systemFontOfSize:14];
    self.logLabel.textColor=[UIColor blueColor];
    self.logLabel.frame=CGRectMake(20, 20, self.view.bounds.size.width -40, 0);
    [self.scrollView addSubview:self.logLabel];
    
    //3.创建按钮
    UIButton *pushButton=[UIButton buttonWithType:UIButtonTypeSystem];
    [pushButton setTitle:@"PUSH" forState:UIControlStateNormal];
    pushButton.frame=CGRectMake(100, 400, 200, 44);
    [pushButton addTarget:self action:@selector(pushNext) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:pushButton];
    
    UIButton *presentButton =[UIButton buttonWithType:UIButtonTypeSystem];
    [presentButton setTitle:@"PRESENT" forState:UIControlStateNormal];
    presentButton.frame=CGRectMake(100, 460, 200, 44);
    [presentButton addTarget:self action:@selector(presentNext) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:presentButton];
    
    self.scrollView.contentSize=CGSizeMake(self.view.bounds.size.width, 600);
}
-(void)log:(NSString *)message
{
    NSString *logMessage =[NSString stringWithFormat:@"[%@] %@\n", [NSDate date],message];
    [self.logText appendString:logMessage];
    self.logLabel.text=self.logText;
    
    //更新Label高度
    CGSize size=[self.logLabel sizeThatFits:CGSizeMake(self.view.bounds.size.width -40, CGFLOAT_MAX)];
    self.logLabel.frame=CGRectMake(20, 20, size.width, size.height);
    
    //输出到控制台
    NSLog(@"%@  -  %@", NSStringFromClass([self class]),message);
}
-(void)pushNext
{
    LifecycleDemoController *nextVC=[[LifecycleDemoController alloc]init];
    [self.navigationController pushViewController:nextVC animated:YES];
}
-(void)presentNext
{
    LifecycleDemoController *nextVC=[[LifecycleDemoController alloc]init];
    UINavigationController *Nav=[[UINavigationController alloc]initWithRootViewController:nextVC];
    UIBarButtonItem *closeButton=[[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(dismiss)];
}
-(void)dismiss
{
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end
