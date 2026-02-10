//
//  CalorieRingView.h
//  FastingTracker
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CalorieRingView : UIView

@property (nonatomic, assign) CGFloat progress; // 0.0 到 1.0

- (void)setProgress:(CGFloat)progress animated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END

