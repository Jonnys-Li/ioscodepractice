//
//  UIImage+LBWImage.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "UIImage+LBWImage.h"

@implementation UIImage (LBWImage)
+(UIImage *)imageOriginalWithName:(NSString*)imageName
{
    UIImage *image = [UIImage systemImageNamed:imageName];
    
    // 使用配置点确保图标大小和样式一致（与跳转后保持一致）
    // 使用 medium 配置点，确保图标大小合适，避免跳转时刷新
    if (@available(iOS 13.0, *)) {
        UIImageSymbolConfiguration *configuration = [UIImageSymbolConfiguration configurationWithPointSize:24 
                                                                                                    weight:UIImageSymbolWeightRegular 
                                                                                                     scale:UIImageSymbolScaleMedium];
        image = [image imageByApplyingSymbolConfiguration:configuration];
    }
    
    return [image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}

+(UIImage *)imageTintedWithName:(NSString*)imageName scale:(CGFloat)scale tintColor:(UIColor *)tintColor
{
    UIImage *image=[UIImage systemImageNamed:imageName];
    if (!image) return nil;
    
    // 计算新的尺寸
    CGSize newSize = CGSizeMake(image.size.width * scale, image.size.height * scale);
    
    // 创建图形上下文并绘制缩放后的图片
    UIGraphicsBeginImageContextWithOptions(newSize, NO, image.scale);
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    // 应用颜色
    [tintColor setFill];
    CGContextTranslateCTM(context, 0, newSize.height);
    CGContextScaleCTM(context, 1.0, -1.0);
    CGContextDrawImage(context, CGRectMake(0, 0, newSize.width, newSize.height), image.CGImage);
    
    // 使用混合模式来应用颜色
    CGContextSetBlendMode(context, kCGBlendModeSourceAtop);
    CGContextFillRect(context, CGRectMake(0, 0, newSize.width, newSize.height));
    
    UIImage *tintedImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return [tintedImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}

@end
