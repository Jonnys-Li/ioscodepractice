//
//  LBWTabBar.h
//  BuDeJie
//
//  Created by zjs on 2026/2/4.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class LBWTabBar;

@protocol LBWTabBarDelegate <NSObject>

@optional
- (void)tabBar:(LBWTabBar *)tabBar didSelectIndex:(NSInteger)index;
- (void)tabBarDidClickPublishButton:(LBWTabBar *)tabBar;

@end

@interface LBWTabBar : UIView

@property (nonatomic, weak) id<LBWTabBarDelegate> delegate;
@property (nonatomic, copy) void(^publishButtonClickBlock)(void);

// 设置选中索引
- (void)setSelectedIndex:(NSInteger)index;

// 添加按钮项
- (void)addTabBarButtonWithTitle:(NSString *)title 
                           image:(UIImage *)image 
                   selectedImage:(UIImage *)selectedImage 
                          isPublish:(BOOL)isPublish;

@end

NS_ASSUME_NONNULL_END
