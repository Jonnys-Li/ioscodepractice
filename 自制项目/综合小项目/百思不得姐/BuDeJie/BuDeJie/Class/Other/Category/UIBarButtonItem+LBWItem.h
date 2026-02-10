//
//  UIBarButtonItem+LBWItem.h
//  BuDeJie
//
//  Created by zjs on 2026/2/4.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIBarButtonItem (LBWItem)
//快速创建对象方法
+(UIBarButtonItem *)itemWithImage:(UIImage*)image highImage:(UIImage *)Himage Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents;
+(UIBarButtonItem *)itemWithImage:(UIImage*)image selImage:(UIImage *)selimage  Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents;

+(UIBarButtonItem *)BackItemWithImage:(UIImage*)image HiImage:(UIImage *)HiImage  Target:(nullable id)target action:(SEL)action forControlEvents:(UIControlEvents)controlEvents Title:(NSString*)title;
@end

NS_ASSUME_NONNULL_END
