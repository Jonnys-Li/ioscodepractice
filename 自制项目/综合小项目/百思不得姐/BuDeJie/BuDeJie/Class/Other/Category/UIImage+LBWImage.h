//
//  UIImage+LBWImage.h
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (LBWImage)
+(UIImage *)imageOriginalWithName:(NSString*)imageName;
+(UIImage *)imageTintedWithName:(NSString*)imageName scale:(CGFloat)scale tintColor:(UIColor *)tintColor;

@end

NS_ASSUME_NONNULL_END
