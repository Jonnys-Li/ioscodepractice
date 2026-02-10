//
//  UIBarButtonItem+LBWItem.m
//  BuDeJie
//
//  Created by zjs on 2026/2/4.
//

#import "UIBarButtonItem+LBWItem.h"

@implementation UIBarButtonItem (LBWItem)
+(UIBarButtonItem *)itemWithImage:(UIImage*)image highImage:(UIImage *)Himage  Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents
{
    //左边按钮
//右边按钮
    UIButton *btn=[UIButton buttonWithType:UIButtonTypeCustom];
    [btn setImage:image forState:UIControlStateNormal];
    [btn setImage:Himage forState:UIControlStateHighlighted];
    [btn sizeToFit];
    [btn addTarget:target action:action forControlEvents:controlEvents];
    return [[UIBarButtonItem alloc]initWithCustomView:btn];
}

+(UIBarButtonItem *)itemWithImage:(UIImage*)image selImage:(UIImage *)selimage  Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents
{
    //左边按钮
//右边按钮
    UIButton *btn=[UIButton buttonWithType:UIButtonTypeCustom];
    [btn setImage:image forState:UIControlStateNormal];
    [btn setImage:selimage forState:UIControlStateSelected];
    [btn sizeToFit];
    [btn addTarget:target action:action forControlEvents:controlEvents];
    return [[UIBarButtonItem alloc]initWithCustomView:btn];
}


+(UIBarButtonItem *)BackItemWithImage:(UIImage*)image HiImage:(UIImage *)HiImage  Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents Title:(NSString*)title
{
    //问题：
    //1.底部条没有隐藏
    //2.返回样式丑：怎么设置？--1 上一个控制器设置 2. 去当前控制器设置（设置控制器）
    //设置导航条左边按钮
    UIButton *backButton=[UIButton buttonWithType:UIButtonTypeCustom];
    [backButton setTitle:title forState:UIControlStateNormal];
    // 确保图片是 Template 模式
    // 设置为 AlwaysTemplate: 图片颜色会随 tintColor 改变（默认行为）
    // 创建一个“中等粗细”的
    // 4. 分别设置
    
    [backButton setImage:image forState:UIControlStateNormal];
    [backButton setImage:HiImage forState:UIControlStateHighlighted];
    [backButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [backButton setTitleColor:[UIColor redColor] forState:UIControlStateHighlighted];
    [backButton setFont:[UIFont boldSystemFontOfSize:20]];
    [backButton sizeToFit];
    [backButton addTarget:target action:action forControlEvents:UIControlEventTouchUpInside];
    backButton.contentEdgeInsets=UIEdgeInsetsMake(0, -20, 0, 0);
    return [[UIBarButtonItem alloc]initWithCustomView:backButton];
}
@end
