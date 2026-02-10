//
//  ViewController.m
//  CoreAnimation
//
//  Created by zjs on 2026/1/19.
//

#import "ViewController.h"

@interface ViewController ()
@property(nonatomic,strong) UIView *myView;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupViews];
    // Do any additional setup after loading the view.
}

-(void)setupViews
{
    self.myView=[[UIView alloc]initWithFrame:self.view.bounds];
    self.myView.backgroundColor=[UIColor redColor];
    [self.view addSubview:self.myView];
    
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    // 1. 创建 X 轴动画
    CABasicAnimation *animX = [CABasicAnimation animationWithKeyPath:@"position.x"];
    animX.toValue = @150;
    
    // 2. 创建 Y 轴动画
    CABasicAnimation *animY = [CABasicAnimation animationWithKeyPath:@"position.y"];
    animY.toValue = @300;
    
    // 3. 创建动画组
    CAAnimationGroup *group = [CAAnimationGroup animation];
    group.animations = @[animX, animY]; // 把两个动画放进去
    
    group.duration = 1.0;
    group.repeatCount = MAXFLOAT;
    group.autoreverses = YES; // 自动翻转
    
    // 4. 将组动画添加到 Layer
    [self.myView.layer addAnimation:group forKey:@"moveGroup"];
}
@end
