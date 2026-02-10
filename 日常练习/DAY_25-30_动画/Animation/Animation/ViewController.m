//
//  ViewController.m
//  Animation
//
//  Created by zjs on 2026/1/29.
//
/*
 实现一个包含多种动画效果的界面，包括淡入淡出、缩放、旋转等；使用 Core Animation 实现一个复杂的动画效果，如进度条动画、加载动画等
 */

#import "ViewController.h"
#import <Masonry/Masonry.h>

@interface ViewController ()
@property(nonatomic,strong)UIView *animatedView;
@property(nonatomic,strong)UIButton *fadeButton;
@property (nonatomic,strong)UIButton *scaleButton;
@property(nonatomic,strong)UIButton *rotationBtn;
@property(nonatomic,strong)UIButton *CoreAnimationButton;
@property(nonatomic,strong)UIButton *LoadingBtn;
@end

@implementation ViewController
-(void)viewDidLoad
{
    [super viewDidLoad];
    [self setupViews];
}

-(void)setupViews
{
    self.animatedView=[[UIView alloc]initWithFrame:CGRectZero];
    self.animatedView.backgroundColor=[UIColor systemRedColor];
    [self.view addSubview:self.animatedView];
    
    self.fadeButton=[[UIButton alloc]init];
    self.scaleButton=[[UIButton alloc]init];
    self.rotationBtn=[[UIButton alloc]init];
    self.CoreAnimationButton=[[UIButton alloc]init];
    self.LoadingBtn=[[UIButton alloc]init];
    

    [self setBtn:self.LoadingBtn title:@"加载动画"];
    
    [self.fadeButton addTarget:self action:@selector(fade) forControlEvents:UIControlEventTouchUpInside];
    [self.scaleButton addTarget:self action:@selector(scale) forControlEvents:UIControlEventTouchUpInside];
    [self.rotationBtn addTarget:self action:@selector(rotate) forControlEvents:UIControlEventTouchUpInside];
    [self.CoreAnimationButton addTarget:self action:@selector(CoreAniMation) forControlEvents:UIControlEventTouchUpInside];
    [self.LoadingBtn addTarget:self action:@selector(addLoadingAnimation) forControlEvents:UIControlEventTouchUpInside];
    
    
    // 1. 红色模块 (保持不变)
    [self.animatedView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view).offset(150);
        make.width.height.equalTo(@150);
        make.centerX.equalTo(self.view);
    }];
    
    // --- 第一行 ---
    
    // 2. 淡入淡出 (基准按钮)
    [self.fadeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.animatedView.mas_bottom).offset(30);
        make.left.equalTo(self.view).offset(10);
        make.height.equalTo(@50);
    }];
    
    // 3. 放缩
    [self.scaleButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.fadeButton); // 顶部对齐
        make.left.equalTo(self.fadeButton.mas_right).offset(10);
        make.right.equalTo(self.view).offset(-10);
        make.height.equalTo(self.fadeButton);
        make.width.equalTo(self.fadeButton); // 关键：等宽，让系统自动计算宽度
    }];
    
    // --- 第二行 ---
    
    // 4. 旋转 (参考第一行左侧按钮)
    [self.rotationBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        // 修正：应该参考 fadeButton 的 BOTTOM (底部)
        make.top.equalTo(self.fadeButton.mas_bottom).offset(10);
        make.left.equalTo(self.fadeButton);    // 左对齐
        make.right.equalTo(self.fadeButton);   // 右对齐（即等宽）
        make.height.equalTo(self.fadeButton);  // 等高
    }];
    
    // 5. 核心动画组 (参考第一行右侧按钮)
    [self.CoreAnimationButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.rotationBtn);    // 与旋转按钮顶部对齐
        make.left.equalTo(self.scaleButton);   // 左对齐
        make.right.equalTo(self.scaleButton);  // 右对齐
        make.height.equalTo(self.scaleButton); // 等高
    }];
    
    [self.LoadingBtn mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.rotationBtn.mas_bottom).offset(10);
        make.left.equalTo(self.rotationBtn);
        make.right.equalTo(self.rotationBtn);
        make.height.equalTo(self.rotationBtn);
    }];
    

}

-(void)setBtn:(UIButton *)button title:(NSString *)title
{
    [button setTitle:title forState:UIControlStateNormal];
    button.backgroundColor=[UIColor systemBlueColor];
    button.layer.cornerRadius=8;
    [self.view addSubview:button];
}

-(void)fade

{
    [UIView animateWithDuration:0.6 animations:^{
        self.animatedView.alpha=self.animatedView.alpha==1.0?0.3:1.0;
    }];
    
}

-(void)scale

{
    [UIView animateWithDuration:0.6 animations:^{
        CGFloat scale=self.animatedView.transform.a==1.0?0.5:1.0;
        self.animatedView.transform=CGAffineTransformMakeScale(scale, scale);
    }];
}
-(void)rotate
{
    [UIView animateWithDuration:0.6 animations:^{
        self.animatedView.transform=CGAffineTransformRotate(self.animatedView.transform, M_PI_2);
    }];
    
}

-(void)CoreAniMation
{
    self.animatedView.transform=CGAffineTransformIdentity;
    CABasicAnimation *scale=[CABasicAnimation animationWithKeyPath:@"transform.scale"];
    scale.fromValue=@(1.0);
    scale.toValue=@(0.5);
    
    
    CABasicAnimation *rotate=[CABasicAnimation animationWithKeyPath:@"transform.rotation"];
    rotate.toValue=@(M_PI *2);
    
    CABasicAnimation *opacity=[CABasicAnimation animationWithKeyPath:@"opacity"];
    opacity.fromValue=@(1.0);
    opacity.toValue=@(0.5);
    
    CAAnimationGroup *group=[CAAnimationGroup animation];
    group.animations=@[scale,rotate,opacity];
    group.duration=1.0;
    group.repeatCount=1.0;
    group.fillMode=kCAFillModeForwards;
    [self.animatedView.layer addAnimation:group forKey:@"groupAnimation"];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.animatedView.layer.opacity=1.0;
        self.animatedView.transform=CGAffineTransformIdentity;
        [self.animatedView.layer removeAllAnimations];
    });
}
- (void)addLoadingAnimation {

    //Dang
    CGPoint center = CGPointMake(205, 225);
    UIBezierPath *path1 = [UIBezierPath bezierPathWithArcCenter:center radius:50 startAngle:-M_PI * 0.5 endAngle:M_PI * 1.5 clockwise:YES];
    
    CAShapeLayer *layer1 = [CAShapeLayer layer];
    layer1.path = path1.CGPath;
    layer1.strokeColor = [UIColor blueColor].CGColor;
    layer1.fillColor = [UIColor whiteColor].CGColor;
    layer1.lineWidth = 5.0;
    layer1.lineCap = kCALineCapRound;
    layer1.strokeEnd = 0;
    [self.view.layer addSublayer:layer1];
    
    CABasicAnimation *anim1 = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
    anim1.toValue = @(1.0);
    anim1.duration = 2.0;
    anim1.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear];
    anim1.fillMode = kCAFillModeForwards;
    [layer1 addAnimation:anim1 forKey:nil];

}
@end
