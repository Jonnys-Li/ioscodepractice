//
//  BottomTabBarView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol BottomTabBarViewDelegate <NSObject>

- (void)bottomTabBarDidSelectIndex:(NSInteger)index;

@end

@interface BottomTabBarView : UIView

@property (nonatomic, weak) id<BottomTabBarViewDelegate> delegate;
@property (nonatomic, assign) NSInteger selectedIndex;

- (void)setSelectedIndex:(NSInteger)index animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END

