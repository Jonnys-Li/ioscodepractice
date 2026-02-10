//
//  ViewController.m
//  UIImage
//
//  Created by zjs on 2025/12/22.
//

#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //2设置毛玻璃效果
    //2.1创建UIImageView对象
    UIImageView *imageView=[[UIImageView alloc]init];
    //2.2设置尺寸
    // 这种方法不好 imageView.frame=CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height);
    //好方法
    imageView.frame=self.view.bounds;
    //2.3设置背景颜色
    imageView.backgroundColor=[UIColor whiteColor];
    //2.4设置背景图片(默认scale to fill）
    imageView.image=[UIImage imageNamed:@"image"];
    //2.5设置图片的内容格式
    imageView.contentMode=UIViewContentModeScaleAspectFit;
//    //2.6加毛玻璃(方法太老被废弃）
//    //2.6.1创建一个毛玻璃
//    UIToolbar *toolbar=[[UIToolbar alloc]init];
//    //2.6.2设置toolbar的frame
//    toolbar.frame=imageView.bounds;
//    imageView.userInteractionEnabled = YES;
//    //2.6.3设置玻璃的样式
//    toolbar.barStyle=UIBarStyleDefault;
//    //2.6.4加载到imageview中
//    [imageView addSubview:toolbar];
    // 2.6 加毛玻璃效果
    // 2.6.1 创建模糊效果类型（有 ExtraLight, Light, Dark 等）
    UIBlurEffect *blur = [UIBlurEffect effectWithStyle:UIBlurEffectStyleExtraLight];

    // 2.6.2 创建视觉效果视图
    UIVisualEffectView *effectView = [[UIVisualEffectView alloc] initWithEffect:blur];

    // 2.6.3 设置尺寸
    effectView.frame = imageView.bounds;

    // 2.6.4 加到 imageView 中
    [imageView addSubview:effectView];
    

//    //1.1 创建UIImageView对象
//    UIImageView *imageView=[[UIImageView alloc]init];
//    //1.2设置frame
//    imageView.frame=CGRectMake(100, 100, 200, 200);
//    //1.3设置背景
//    imageView.backgroundColor=[UIColor greenColor];
//    //1.4设置图片(png不需要后缀）
//    imageView.image = [UIImage imageNamed:@"image"];
//    
//    
// 
//     UIViewContentModeRedraw, //重新绘制（核心绘图） drawRact
//     
//     //带有Scale，表明图片有可能被拉伸或压缩
//     UIViewContentModeScaleToFill, //完全的压缩或拉伸
//     
//     //Aspect比例，缩放是带有比例的
//     UIViewContentModeScaleAspectFit,  //宽高比不变Fit适应
//     UIViewContentModeScaleAspectFill,  //宽高比不变，fill填充
//     
////不带Scale，表明图片不可能被拉伸/压缩
//     UIViewContentModeCenter,
//     UIViewContentModeTop,
//     UIViewContentModeBottom,
//     UIViewContentModeLeft,
//     UIViewContentModeRight,
//     UIViewContentModeTopLeft,
//     UIViewContentModeTopRight,
//     UIViewContentModeBottomLeft,
//     UIViewContentModeBottomRight,
//   
//    //1.5设置图片的内容模式
//    imageView.contentMode= UIViewContentModeScaleAspectFill;
//    //图片太大了，所以要裁剪多余的部分
//    // 图片会等比例缩放直到铺满整个框，超出部分配合 clipsToBounds 裁剪
//    //imageView.contentMode = UIViewContentModeScaleAspectFill;
//    imageView.clipsToBounds = YES;//直接使用这句话会被直接裁完
    //2.0加到控制器的view中
    [self.view addSubview:imageView];
 
    
}


@end
