//
//  GestureDemoViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//
/*
 1.响应者链
 - 基本概念
    - 响应者链是事件传递的路径
    - 从第一响应者开始，向上传递到window
    - 每个响应者都有nextResponder属性
 - 响应者链路径
 View -> SuperView -> ViewController -> Window -> Application
 - 响应者方法
    - touchesBegan:withEvent: - 触摸开始
    - touchesMoved:withEvent: - 触摸移动
    - touchesEnded:WithEvent: - 触摸结束
    - touchesCancelled:withEvent:  - 触摸取消
2.Hit-Test机制
- 基本概念
    - 确定触摸事件发生在哪一个视图上
    - 使用hitTest:withEvent方法
    - 使用pointInside:WithEvent方法
    - 使用pointInside：withEvent： 判断点是否在视图内
 - 查找流程
    - 从window开始，向下查找
    - 调用pointInside：withEvent：判断点是否在视图内
    - 如果在，递归查找子视图
    - 返回最上层包含该点的视图
 - 自定义Hit——test
 ```objc
 -(UIView*) hitTest:(CGPoint)point withEvent:(UIEvent *) evnet{
 //扩大点击范围
 CGRect expandedBounds=CGrectInset(self.bounds,-20,-20);
 if(CGRectContainsPoint(expandedBounds,point)){
 return self;
 }
 return [super hitTest:point withEvent:event];
 }
 ```
 3.事件传递流程
 - 传递阶段（Hit-Testing）
    - 系统确定触摸点所在的视图
    - 从Window开始，向下查找
    - 返回最上层视图作为第一响应者
 - 响应阶段（Responder Chain）
    - 从第一响应者开始
    - 如果第一响应者不处理，传递给nextResponder
    - 沿着响应者链向上传递
    - 如果不处理，事件被丢弃
 4.手势识别（UIGestureRecognizer）
 - 常用手势类型
    - UITapGestureRecognizer - 点击手势
    - UIPanGestureRecognizer -拖动手势
    - UIPinchGestureRecognizer - 缩放手势
    - UIRotationGestureRecognizer - 旋转手势
    - UILongPressGestureRecognizer - 长按手势
    - UISwipeGestureRecognizer - 滑动手势
 - 手势状态
    - UIGestureRecognizerStatePossible -可能
    - UIGestureRecognizerStateBegan - 开始
    - UIgestureRecognizerStateChanged -改变
    - UIGestureRecognizerStateEnded - 结束
    - UIGestureRecognizerStateCancelled - 取消
    - UIGestureRecognizerStateFailed -失败
 - 手势代理
    - UIGestureRecognizerDelegate:手势代理协议
    - gestureRecoginizer:shouldReceiveTouch - 是否接受触摸
    - gestureRecognizer:shouldRecognizerSimultaneoslyWithGestureRecognizer: - 是否同时识别
5. 手势冲突处理
 - 冲突场景
    - 多个手势同时识别
    - 手势与scrollView冲突
    - 手势优先级问题
 - 解决方法
    - 使用代理方法控制手势识别
    - 设置手势依赖关系
    - 设置手势优先级
    -使用reqiureGestureRecognizerToFail：
 */

#import "GestureDemoViewController.h"
#import "CustomHitTestView.h"

@interface GestureDemoViewController ()<UIGestureRecognizerDelegate>
@property (nonatomic,strong) UIScrollView *scrollView;
@property (nonatomic,strong) UIView *targetView;
@property (nonatomic,strong) UILabel *logLabel;
@property (nonatomic,strong) NSMutableString *logText;
@end

@implementation GestureDemoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"事件处理演示";
    self.view.backgroundColor=[UIColor whiteColor];
    self.logText=[NSMutableString string];
    
    [self setupscrollView];
    [self setupHitTestDemo];
    [self setupGestureDemo];
    [self setupGestureConflictDemo];

}

-(void)setupscrollView{
    self.scrollView =[[UIScrollView alloc]initWithFrame:self.view.bounds];
    self.scrollView.contentSize=CGSizeMake(self.view.bounds.size.width, 1500);
    [self.view addSubview:self.scrollView];
    
}

-(void)setupHitTestDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 20, 300, 30)];
    titleLabel.text=@"自定义hit-Test扩大点击区域";
    titleLabel.font=[UIFont systemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    
    //普通视图（点击区域小）
    UIView *normalView=[[UIView alloc]initWithFrame:CGRectMake(20, 60, 100, 100)];
    normalView.backgroundColor=[UIColor redColor];
    UITapGestureRecognizer *normalTap=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(handleNormalTap:)];
    [normalView addGestureRecognizer:normalTap];
    [self.scrollView addSubview:normalView];
    UILabel *normalLabel=[[UILabel alloc]initWithFrame:CGRectMake(130, 60, 200, 100)];
    normalLabel.text=@"普通视图（点击区域小）";
    normalLabel.numberOfLines=0;
    normalLabel.font=[UIFont systemFontOfSize:12];
    [self.scrollView addSubview:normalView];
    
    //自定义Hit-Test视图（点击区域大）
    CustomHitTestView *customView=[[CustomHitTestView alloc]initWithFrame:CGRectMake(20, 180, 100, 100)];
    customView.backgroundColor=[UIColor blueColor];
    customView.hitTestExpansion=30;
    UITapGestureRecognizer *customTap=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(handleCustomTap:)];
    [customView addGestureRecognizer:customTap];
    [self.scrollView addSubview:customView];
    
    UILabel *customLabel=[[UILabel alloc]initWithFrame:CGRectMake(130, 180, 200,100)];
    customLabel.text=@"自定义HitTest视图";
    customLabel.numberOfLines=0;
    customLabel.font=[UIFont systemFontOfSize:12];
    [self.scrollView addSubview:customLabel];
    
    
    
}
-(void)setupGestureDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 300, 300, 30)];
    titleLabel.text=@"多种手势识别";
    titleLabel.font=[UIFont boldSystemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    
    //目标视图
    self.targetView=[[UIView alloc]initWithFrame:CGRectMake(100, 340, 150, 150)];
    self.targetView.backgroundColor=[UIColor systemBlueColor];
    [self.scrollView addSubview:self.targetView];
    
    //点击手势
    UITapGestureRecognizer *tap=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(handleTap:)];
    tap.numberOfTapsRequired=1;
    [self.targetView addGestureRecognizer:tap];
    
    //双击手势
    UITapGestureRecognizer *tap2=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(handleDoubleTap:)];
    tap2.numberOfTapsRequired=2;
    [self.targetView addGestureRecognizer:tap2];
    //单点手势只有双击手势失败后才会识别
    [tap requireGestureRecognizerToFail:tap2];
    
    //拖动手势
    UIPanGestureRecognizer *pan=[[UIPanGestureRecognizer alloc]initWithTarget:self action:@selector(handlePan:)];
    [self.targetView addGestureRecognizer:pan];
    //缩放手势
    UIPinchGestureRecognizer *pinch=[[UIPinchGestureRecognizer alloc]initWithTarget:self action:@selector(handlePinch:)];
    pinch.delegate=self;
    [self.targetView addGestureRecognizer:pinch];
//日志Label
    self.logLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 510, 335, 200)];
    self.logLabel.numberOfLines=0;
    self.logLabel.font=[UIFont systemFontOfSize:12];
    self.logLabel.backgroundColor=[UIColor lightGrayColor];
    self.logLabel.text=@"手势日志将显示在这里";
    [self.scrollView addSubview:self.logLabel];
}

-(void) setupGestureConflictDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 730, 300, 30)];
    titleLabel.text=@"手势冲突解决演示";
    titleLabel.font=[UIFont boldSystemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    UILabel *infoLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 770, 335, 100)];
    infoLabel.text=@"上面的视图同时支持缩放和旋转手势，通过代理方法允许同时识别";
    infoLabel.font=[UIFont systemFontOfSize:12];
    infoLabel.numberOfLines=0;
    [self.scrollView addSubview:infoLabel];
    
}

-(void)log:(NSString *)message
{
    [self.logText appendFormat:@"%@\n",message];
    self.logLabel.text=self.logText;
    NSLog(@"%@",message);
    
}

#pragma mark- Gesture Handlers
-(void)handleNormalTap:(UITapGestureRecognizer *)gesture
{
    [self log:@"普通视图被点击"];
}

-(void)handleCustomTap:(UITapGestureRecognizer *)gesture
{
    [self log:@"自定义视图被点击（区域扩大）"];
}

-(void)handleTap:(UITapGestureRecognizer *)gesture
{
    [self log:@"单机手势"];
}
-(void)handleDoubleTap:(UITapGestureRecognizer *)gesture
{
    [self log:@"双击手势"];
}
-(void)handlePan:(UIPanGestureRecognizer *)gesture
{
    CGPoint translation=[gesture translationInView:self.scrollView];
    switch (gesture.state) {
        case UIGestureRecognizerStateBegan:
            [self log:@"拖动手势开始"];
            break;
        case UIGestureRecognizerStateChanged:
            self.targetView.center=CGPointMake(self.targetView.center.x+translation.x, self.targetView.center.y+translation.y);
            [gesture setTranslation:CGPointZero inView:self.scrollView];
            break;
            
        case UIGestureRecognizerStateEnded:
            [self log:@"拖动手势结束"];
            break;
        default:
            break;
    }
}

-(void)handlePinch:(UIPinchGestureRecognizer *)gesture
{
    if (gesture.state==UIGestureRecognizerStateChanged) {
        CGFloat scale=gesture.scale;
        self.targetView.transform=CGAffineTransformScale(self.targetView.transform, scale, scale);
        gesture.scale=1.0;
    }
    
}

-(void)handleRotation:(UIRotationGestureRecognizer *)gesture
{
    if (gesture.state==UIGestureRecognizerStateChanged) {
        CGFloat rotation=gesture.rotation;
        self.targetView.transform=CGAffineTransformRotate(self.targetView.transform, rotation);
        gesture.rotation=0;
    }
}
#pragma mark-UIGestureRecognizerDelegate
-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
{
    //允许缩放和旋转手势同时识别
    if ([gestureRecognizer isKindOfClass:[UIPinchGestureRecognizer class]] && [otherGestureRecognizer isKindOfClass:[UIRotationGestureRecognizer class]]) {
        return YES;
    }
    if ([gestureRecognizer isKindOfClass:[UIRotationGestureRecognizer class]] &&[otherGestureRecognizer isKindOfClass:[UIPinchGestureRecognizer class]]) {
        return YES;
    }
    
    
    return NO;
}


@end
