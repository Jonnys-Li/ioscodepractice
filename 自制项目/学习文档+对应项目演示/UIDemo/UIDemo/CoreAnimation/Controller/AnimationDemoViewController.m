//
//  AnimationDemoViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//
/*
 1.UIView Animation
 - 基础动画
 ```objc
 [UIView aniamteWithDuration:0.3 animations:^{
 view.alpha=0.5;
 view.frame=CGRectMake(100,100,200,200);
 }];
 ```
 -带动画完成回调
 ```objc
 [UIView animationDuration:0.3 animation:^{
 view.alpha=0.5;
 
 }completion:^(BOOL finished){
 //完成动画后的操作
 }
 ];
 ```
 - 动画选项
 ```objc
 [UIView animationDuration:0.3 delay:0 options:UIViewAnimationCurveEaseInOut animations:^{
 view.alpha=0.5;
 }completion:nil];
 ```
 - 常用选项：
    - UIViewAnimationOptionCurveEaseInOut - 缓入缓出
    - UIViewAnimationOptionCurveEaseIn - 缓入
    - UIViewAnimationOptionCurveEaseOut - 缓出
    - UIViewAnimationOptionRepeat - 重复
    - UIViewAnimationOptionAutoreverse - 自动反转
 - Spring动画
 ```objc
 [UIview animationWithDuration:0.5 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:0 animations:^{
 view.frame=CGRectMake(100,100,200,200);
 } completion:nil];
 ```
 - 参数说明
    - damping - 阻尼系数（0-1），越小弹性越大
    - initialSpring Velocity - 初始速度
 2.Core Animation
 - CABAsicAnimation：
 ```objc
 CABasicAnimation *animation=[CABasicAnimation animationWithKeyPath:@"transform.scale"];
 animation.forValue=@(1.0);
 animation.toValue=@(1.5);
 animation.duration =0.3;
 animation.fillMode=kCAFillModeForwards;
 animation.removedOnCompletion=NO;
 [layer addAnimation:animation forKey:@"sacleAnimation"];
 ```
 - 常用KeyPath：
    - transform.scale - 缩放
    - transform.rotation - 旋转
    - transform.traslation - 位移
    - opacity - 透明度
    - backgroundColor - 背景色
    - position - 位置
    - bounds - 大小
 - CAKeyframeAnimation（关键帧动画）
 ```objc
 CAKeyframeAnimation *animation =[CAKeyframeAnimation animationWithkeyPath:@"position"];
 animation.value=@[
 [NSValue valueWithCGPoint:CGPointMake(100,100)],
 [NSValue valueWithCGPoint:CGPointMake(200,100)],
 [NSValue valueWithCGPoint:CGPointMake(200,200)],
 [NSValue valueWithCGPoint: CGPointMake(100,200)]
 ];
 animation.duration =2.0;
 amimation.repeatCount =HUGE_VALF;
 [layer addAnimation:animation forKey:@"pathAnimation"];
 ```
 - CAAnimationGroup 动画组
 ```objc
 CAAnimationGroup *group= [CAAnimationGroup animation];
 group.animation =@[scaleAnimation, rotationAnimation, opacityAnimation];
 group.duration =2.0;
 [layer addAnimation:group forKey:@"groupAnimation"];
 ```
 - CATransition转场动画
 ```objc
 CATransition *transition=[CATransition animation];
 transition.type=kCATransitionFade;
 transition.duration=0.3;
 [view.layer addAnimation:transition forKey:@"transition"];
 ```
 - 常用效果：
    - kCATransitionFade - 淡入淡出
    - kCATransitionMoveIn -移入
    - kCATransitionPush - 推出
    - kCATransitionReveal - 揭示
 
 
 */
#import "AnimationDemoViewController.h"

@interface AnimationDemoViewController ()
@property(nonatomic,strong) UIView *animatedView;
@property(nonatomic,strong) UIButton * fadeButton;
@property (nonatomic,strong)UIButton * scaleButton;
@property (nonatomic,strong) UIButton * rotationButton;
@property (nonatomic,strong) UIButton *springButton;
@property (nonatomic,strong) UIButton *coreAnimationButton;
@end

@implementation AnimationDemoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"动画演示";
    self.view.backgroundColor=[UIColor whiteColor];
    [self setupViews];

}

-(void)setupViews{
    
    //创建动画视图
    self.animatedView=[[UIView alloc]initWithFrame:CGRectMake(150, 200, 100, 100)];
    self.animatedView.backgroundColor=[UIColor systemBlueColor];
    [self.view addSubview:self.animatedView];
    
    //创建按钮
    CGFloat buttonWidth=120;
    CGFloat buttonHeight=44;
    CGFloat spacing =20;
    CGFloat startY=400;
    
    self.fadeButton =[self createBtnWithTitile:@"淡入淡出" frame:CGRectMake(20, startY, buttonWidth, buttonHeight)];
    [self.fadeButton addTarget:self action:@selector(fadeAnimation) forControlEvents:UIControlEventTouchUpInside];
    
    self.scaleButton=[self createBtnWithTitile:@"缩放" frame:CGRectMake(20+buttonWidth +spacing, startY, buttonWidth, buttonHeight)];
    [self.scaleButton addTarget:self action:@selector(scaleAnimation) forControlEvents:UIControlEventTouchUpInside];
    
    self.rotationButton=[self createBtnWithTitile:@"旋转" frame:CGRectMake(20, startY +buttonHeight +spacing, buttonWidth, buttonHeight)];
    [self.rotationButton addTarget:self action:@selector(rotationAnimation) forControlEvents:UIControlEventTouchUpInside];
    
    self.springButton=[self createBtnWithTitile:@"Spring" frame:CGRectMake(20+ buttonWidth +spacing, startY +buttonHeight +spacing, buttonWidth, buttonHeight)];
    [self.springButton addTarget:self action:@selector(springAnimation) forControlEvents:UIControlEventTouchUpInside];
    
    self.coreAnimationButton=[self createBtnWithTitile:@"CoreAnimation" frame:CGRectMake(20, startY +(buttonHeight+spacing)*2, buttonWidth*2+spacing, buttonHeight)];
    [self.coreAnimationButton addTarget:self action:@selector(coreAnimationDemo) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.fadeButton];
    [self.view addSubview:self.scaleButton];
    [self.view addSubview:self.rotationButton];
    [self.view addSubview:self.springButton];
    [self.view addSubview:self.coreAnimationButton];
    
}


-(UIButton *)createBtnWithTitile:(NSString *)title frame:(CGRect)frame
{
    UIButton *btn=[UIButton buttonWithType:UIButtonTypeSystem];
    btn.frame=frame;
    [btn setTitle:title forState:UIControlStateNormal];
    btn.backgroundColor=[UIColor systemGrayColor];
    btn.layer.cornerRadius=8;
    return btn;
}

#pragma mark- UIView Animation
-(void)fadeAnimation{
    //淡入淡出
    [UIView animateWithDuration:0.5 animations:^{
        self.animatedView.alpha=self.animatedView.alpha==1.0 ? 0.3 : 1.0;
        
    }];
}
-(void)scaleAnimation{
    //缩放动画
    [UIView animateWithDuration:0.5 animations:^{
        CGFloat scale=self.animatedView.transform.a ==1.0 ? 1.5 :1.0;
        self.animatedView.transform=CGAffineTransformMakeScale(scale, scale);
    }];
}
-(void)rotationAnimation
{
    [UIView animateWithDuration:0.5 animations:^{
     self.animatedView.transform=CGAffineTransformRotate(self.animatedView.transform, M_PI_2);
        
    }];
}
-(void)springAnimation
{
    [UIView animateWithDuration:0.6 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0.5 options:0 animations:^{
        self.animatedView.center=CGPointMake(arc4random() % 300+50, arc4random() %300 +150);
    } completion:nil];
}


#pragma mark- Core Animation

-(void)coreAnimationDemo
{
    //重置transform
    self.animatedView.transform=CGAffineTransformIdentity;
    
    //创建动画组
    CABasicAnimation *scaleAnimation=[CABasicAnimation animationWithKeyPath:@"transform.scale"];
    scaleAnimation.fromValue=@(1.0);
    scaleAnimation.toValue=@(1.5);
    CABasicAnimation *rotationAnimation=[CABasicAnimation animationWithKeyPath:@"transform.rotation"];
    rotationAnimation.toValue=@(M_PI_2 *2);
    
    CABasicAnimation *opacityAnimation=[CABasicAnimation animationWithKeyPath:@"opacity"];
    opacityAnimation.fromValue=@(1.0);
    opacityAnimation.toValue=@(0.5);
    
    CAAnimationGroup *group=[CAAnimationGroup animation];
    group.animations=@[scaleAnimation,rotationAnimation,opacityAnimation];
    group.duration=1.0;
    group.repeatCount=1;
    group.fillMode=kCAFillModeForwards;
    group.removedOnCompletion=NO;
    
    [self.animatedView.layer addAnimation:group forKey:@"groupAnimation"];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        //关键：移除之前添加的动画key
        [self.animatedView.layer removeAnimationForKey:@"groupAnimation"];
        self.animatedView.layer.opacity=1.0;
        self.animatedView.transform=CGAffineTransformIdentity;
    });
}

@end
