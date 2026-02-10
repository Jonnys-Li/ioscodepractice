//
//  LBWBarViewController.h
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWBarViewController : UITabBarController

/// 控制自定义 TabBar 的显示/隐藏
/// @param hidden 是否隐藏
/// @param animated 是否使用动画
- (void)setTabBarHidden:(BOOL)hidden animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
