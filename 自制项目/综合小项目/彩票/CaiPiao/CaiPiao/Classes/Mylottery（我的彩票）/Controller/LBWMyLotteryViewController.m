//
//  LBWMyLotteryViewController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWMyLotteryViewController.h"

@interface LBWMyLotteryViewController ()
@property(nonatomic,strong) UIImageView * myView;
@property(nonatomic,strong)UIButton *btn;
@end

@implementation LBWMyLotteryViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupViews];
 
}

-(void)setupViews{
    //上方的view有了
    self.myView=[[UIImageView alloc]initWithFrame:CGRectMake(0, 0, self.view.frame.size.width/2, self.view.frame.size.height/2)];
    self.myView.image=[UIImage imageNamed:@"My_gettery"];
    self.myView.contentMode=UIViewContentModeScaleAspectFill;
    self.myView.center=self.view.center;
    [self.view addSubview:self.myView];
    //下方的button
    self.btn=[UIButton buttonWithType:UIButtonTypeSystem];
    // 1. 定义按钮的大小
    CGFloat btnWidth = self.view.frame.size.width -60;
    CGFloat btnHeight = 33;

    // 2. 核心计算：获取 myView 的底部坐标
//    CGRectGetMaxY = self.myView.frame.origin.y + self.myView.frame.size.height;
    CGFloat minYForButton = CGRectGetMaxY(self.myView.frame);

    // 3. 设置 Frame (水平居中，垂直靠在 myView 下方 20 像素处)
    self.btn.frame = CGRectMake((self.view.frame.size.width - btnWidth) / 2.0,
                                 minYForButton + 20,
                                 btnWidth,
                                 btnHeight);
    self.btn.backgroundColor=[UIColor redColor];
    self.btn.layer.cornerRadius=10;
    self.btn.layer.masksToBounds=YES;
    self.btn.tintColor=[UIColor whiteColor];
    [self.btn setTitle:@"登陆" forState:UIControlStateNormal];
    self.btn.titleLabel.font=[UIFont systemFontOfSize:15];
    [self.view addSubview:self.btn];
    
    
    //4.设置导航栏左上角
    UIButton *button=[[UIButton alloc]init];
    [button setImage:[UIImage systemImageNamed:@"flag.fill"] forState:UIControlStateNormal];
    [button setTitle:@"客服" forState:UIControlStateNormal];
    [button setBackgroundColor:[UIColor clearColor]];
    [button setTitleColor:[UIColor darkGrayColor] forState:UIControlStateNormal];
    [button sizeToFit];
    self.navigationItem.leftBarButtonItem=[[UIBarButtonItem alloc]initWithCustomView:button];
    //5.设置导航栏右上角
    // 1. 创建按钮，使用系统自带的齿轮图标 gearshape.fill
    UIButton *rbtn = [UIButton buttonWithType:UIButtonTypeCustom];
    UIImage *sysImage = [UIImage systemImageNamed:@"gearshape.fill"];

    // 2. 设置按钮大小 (25x25 是导航栏的标准图标尺寸)
    rbtn.frame = CGRectMake(0, 0, 30, 30);

    // 3. 设置图标和颜色 (白色可以让它在橘色导航栏上非常清晰)
    [rbtn setImage:sysImage forState:UIControlStateNormal];
    rbtn.tintColor = [UIColor blueColor];

    // 4. 关键：设置图片填充模式，确保不拉伸
    rbtn.imageView.contentMode = UIViewContentModeScaleAspectFit;

    // 5. 事件绑定
    [rbtn addTarget:self action:@selector(config) forControlEvents:UIControlEventTouchUpInside];

    // 6. 放入导航栏
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rbtn];
    
    
}
-(void)config
{
    
    //4.设置导航栏的右上角点击时候调用
    
}

@end
