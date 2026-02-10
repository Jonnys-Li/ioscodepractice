//
//  ViewController.m
//  OffscreenRendering
//
//  Created by zjs on 2026/1/20.
//
/**
 离屏渲染必会问题
 1.在iOS开发中，那些动作会触发离屏渲染？
 2.离屏渲染是在哪一步进行的？为什么？
 3.设置corner Radius一定会触发离屏渲染吗？
 4.解释一下离屏渲染触发的条件是什么？他的逻辑是什么吗？
 5.既然离屏渲染开发者都不想触发他，那他为什么存在？
 6.苹果为什么要推出离屏渲染这样的解决方案
 7.普通渲染和离屏渲染的流程？
 **/
/** 需要的知识
 1.CPU和GPU的区别：
 - CPU更擅长逻辑判断问题，
 - GPU更擅长：
        - 渲染
        - 运算能力 -> 音视频解码/ 视频滤镜，特效处理/机器学习
 2.显示器成像的原理（几代显示器的变化）
 - 第一代：随机扫描显示（只能绘制路径，不能显示图形）
 - 第二代：光栅显示器：使用**单一帧缓冲区**存储器像素画图像，颜色用RGB通道计算
        - 缺点：因为是横向从上到下扫描，所以在面对复杂图像时会导致屏幕撕裂(上半部分是旧的位图数据，下半部分是更新后的帧缓存区数据）
        - 解决方法：
            -1.双缓存区：采用**两个缓冲区** 分别把上一帧和下一帧的数据放在不同的两个缓冲区，依此进行交换，就不会在一个缓冲区里出现两种结果
            -2.垂直同步：；使用垂直同步信号，直到整个图形打印完毕才刷新
            - 新问题：掉帧
 
 */


#import "ViewController.h"

@interface ViewController ()

@end


@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    /**1.蓝色**/
 //1.按钮触发离屏渲染：
    UIButton *btn=[UIButton buttonWithType:UIButtonTypeCustom];
    btn.frame=CGRectMake(100, 100, 200, 200);
    
    [btn setBackgroundImage:[UIImage systemImageNamed:@"house.fill"] forState:UIControlStateNormal];
    btn.imageView.contentMode=UIViewContentModeScaleAspectFit;
    [self.view addSubview:btn];
    //设置圆角
    btn.layer.cornerRadius=50;
    btn.clipsToBounds=YES;
    

    /**2.黑色**/
    UIButton *btn2=[UIButton buttonWithType:UIButtonTypeCustom];
    btn2.frame=CGRectMake(100, 300, 300, 300);
    [btn2 setBackgroundImage:[UIImage systemImageNamed:@"house.fill"] forState:UIControlStateNormal];
    [self.view addSubview:btn2];
    
    //设置图片的圆角
    btn2.tintColor=[UIColor blackColor];
    btn2.imageView.layer.cornerRadius=50;
    btn2.imageView.clipsToBounds=YES;
    
    /**3.绿色**/
    //1.按钮触发离屏渲染：
       UIButton *btn3=[UIButton buttonWithType:UIButtonTypeCustom];
    btn3.frame=CGRectMake(100, 500, 50, 50);
       
       [btn3 setImage:[UIImage systemImageNamed:@"house.fill"] forState:UIControlStateNormal];
    btn3.imageView.contentMode=UIViewContentModeScaleAspectFit;
       [self.view addSubview:btn3];
       //设置圆角
    btn3.imageView.tintColor=[UIColor greenColor];
//    btn3.layer.cornerRadius=50;
    btn3.clipsToBounds=YES;
    
    
    /**4 .红色**/
    //1.按钮触发离屏渲染：
       UIButton *btn4=[UIButton buttonWithType:UIButtonTypeCustom];
    btn4.frame=CGRectMake(100, 700, 100, 100);
       
       [btn4 setImage:[UIImage systemImageNamed:@"house.fill"] forState:UIControlStateNormal];
    btn4.imageView.tintColor=[UIColor redColor];
    btn4.imageView.contentMode=UIViewContentModeScaleAspectFit;
    btn4.contentHorizontalAlignment = UIControlContentHorizontalAlignmentFill;
    btn4.contentVerticalAlignment = UIControlContentVerticalAlignmentFill;
       [self.view addSubview:btn4];
       //设置圆角
    btn4.imageView.layer.cornerRadius=50;
    btn4.clipsToBounds=YES;
    
    

}


@end
