//
//  RenderDemoViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//
/*
 1. UIView 和 CALayer的关系
 - UIView是CALayer的容器和代理
 - UIView可以用于用户交互（触摸事件）
 - CALayer 负责显示内容（渲染）
 - 每一个UIView都有一个对应的CALayer
 2.各自的优缺点：
 - UIView：可以用于交互，
 - CALayer：可以跨平台，性能好，效率快
 3.渲染流程：
 - 渲染管线 ：
    - 布局：计算视图的frame ，调用layoutSubViews
    - 显示： 调用drawRect： 或者drawLayer：incontext： ，生成位图数据
    - 准备： 准备图片和其他资源 ， 解码图片
    - 提交： 将渲染树提交到Render Server - 打包渲染命令
    - 渲染： 在GPU上渲染 - 显示到屏幕
 - 渲染时机：
    - setNeedDisplay： - 标记需要重绘，下一帧渲染
    - setNeedsLayout： - 标记需要重新布局
    - layoutIfNeed： - 立即执行布局
    - displayIfNeeded： - 立即执行绘制
 4.离屏渲染：
 - 什么是离屏渲染？
    - 在屏幕外的缓冲区渲染
    - 渲染完成后复制到屏幕
    - 会增加GPU负担，影响性能
 - 触发离屏渲染的情况
    - cornerRadius +masksToBounds
    - shadow
    - shouldRasterize =YES
    - group opcaity < 1.0
    - 自定义drawRect
 - 如何避免
    - 使用图片代替圆角
    - 使用shadowPath
    - 避免不必要的shouldRasterize
    - 减少透明视图
 5.性能优化：
 - 减少重绘
    - 避免频繁调用setNeddsDisplay
    - 使用CALayer代替UIView
    - 缓存绘制结果
 - 优化渲染
    - 减少视图层级
    - 避免离屏渲染
    - 使用硬件加速
    - 合理使用shouldRasterize
 
 */

#import "RenderDemoViewController.h"

@interface RenderDemoViewController ()
@property(nonatomic,strong)UIScrollView *scrollView;
@end

@implementation RenderDemoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"离屏渲染演示";
    self.view.backgroundColor=[UIColor whiteColor];
    
    [self setupScrollView];
    [self setupPerformanceDemo];
    [self setupViewAndLayerDemo];
    [self setupOffscreenRednderingDemo];
    
    
}
-(void)setupScrollView
{
    self.scrollView =[[UIScrollView alloc]initWithFrame:self.view.bounds];
    self.scrollView.contentSize=CGSizeMake(self.view.bounds.size.width, 1500);
    [self.view addSubview:self.scrollView];
}
-(void)setupViewAndLayerDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 20, 300, 30)];
    titleLabel.text=@"UIVIEW AND CALyer";
    titleLabel.font =[UIFont boldSystemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    
    //UIVIew
    
    UIView *view=[[UIView alloc]initWithFrame:CGRectMake(20, 60, 200, 200)];
    view.backgroundColor=[UIColor blueColor];
    
    //直接操作CALyer
    view.layer.cornerRadius=20;
    view.layer.borderWidth=3;
    view.layer.borderColor=[UIColor redColor].CGColor;
    view.layer.shadowColor=[UIColor blackColor].CGColor;
    view.layer.shadowOffset=CGSizeMake(0, 5);
    view.layer.shadowOpacity=0.5;
    view.layer.shadowRadius=10;
    [self.scrollView addSubview:view];
    
    
    //添加子layer
    CALayer *sublayer=[CALayer layer];
    sublayer.frame=CGRectMake(50, 50, 100, 100);
    sublayer.backgroundColor=[UIColor yellowColor].CGColor;
    sublayer.cornerRadius=10;
    [view.layer addSublayer:sublayer];
}
-(void)setupOffscreenRednderingDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 300, 300, 30)];
    titleLabel.text=@"离屏渲染演示（会触发离屏渲染）";
    titleLabel.font=[UIFont systemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    
    //1. cornerRadius +maskToBounds（会触发离屏渲染）
    UIView *view1=[[UIView alloc]initWithFrame:CGRectMake(20, 340, 100, 100)];
    view1.backgroundColor=[UIColor redColor];
    view1.layer.cornerRadius=20;
    view1.layer.masksToBounds=YES;//触发离屏渲染
    [self.scrollView addSubview:view1];
    
    UILabel *label1=[[UILabel alloc]initWithFrame:CGRectMake(130, 340, 200,100)];
    label1.text=@"cornerRadius +maskToBounds";
    label1.numberOfLines=0;
    label1.font=[UIFont systemFontOfSize:12];
    [self.scrollView addSubview:label1];
    
    //2.shadow（会触发离屏渲染）
    UIView *view2=[[UIView alloc]initWithFrame:CGRectMake(20, 460, 200, 100)];
    view2.backgroundColor=[UIColor blueColor];
    view2.layer.shadowColor=[UIColor blackColor].CGColor;
    view2.layer.shadowOffset=CGSizeMake(0, 5);
    view2.layer.shadowOpacity=0.5;
    view2.layer.shadowRadius=10;//触发离屏渲染
    
    [self.scrollView addSubview:view2];
    
    UILabel *label2=[[UILabel alloc]initWithFrame:CGRectMake(130, 460, 200, 100)];
    label2.text=@"shadow(使用shadowPath可以避免）";
    label2.numberOfLines=0;
    label2.font=[UIFont systemFontOfSize:12];
    [self.scrollView addSubview:label2];
    
    //3.should Rasterize（会触发离屏渲染）
    UIView *view3=[[UIView alloc]initWithFrame:CGRectMake(20, 580, 100, 100)];
    view3.backgroundColor=[UIColor greenColor];
    view3.layer.shouldRasterize=YES;//触发离屏渲染
    view3.layer.rasterizationScale=[UIScreen mainScreen].scale;
    [self.scrollView addSubview:view3];
}
-(void)setupPerformanceDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 720, 300, 30)];
    titleLabel.text=@"性能优化展示";
    titleLabel.font=[UIFont boldSystemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    //使用CALayer代替UIView（不需要交互时）
    CALayer *layer=[CALayer layer];
    layer.frame=CGRectMake(20, 760, 100, 100);
    layer.backgroundColor=[UIColor purpleColor].CGColor;
    layer.cornerRadius=10;
    [self.scrollView.layer addSublayer:layer];
    
    //使用shadowPath避免离屏渲染
    UIView *optimizedView =[[UIView alloc]initWithFrame:CGRectMake(20, 880, 100, 100)];
    optimizedView.backgroundColor=[UIColor orangeColor];
    optimizedView.layer.shadowColor=[UIColor blackColor].CGColor;
    optimizedView.layer.shadowOffset=CGSizeMake(0, 5);
    optimizedView.layer.shadowOpacity=0.5;
    optimizedView.layer.shadowRadius=10;
    
    //设置shadowPath可以避免离屏渲染
    optimizedView.layer.shadowPath=[UIBezierPath bezierPathWithRect:optimizedView.bounds].CGPath;
    [self.scrollView addSubview:optimizedView];
    
}

@end
