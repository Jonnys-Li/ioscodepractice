//
//  CalorieRingContentView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CalorieRingContentView : UIView

@property (nonatomic, strong, readonly) UILabel *caloriesLabel;
@property (nonatomic, strong, readonly) UILabel *kcalLeftLabel;

- (instancetype)init;
- (instancetype)initWithFrame:(CGRect)frame;
- (void)updateCalories:(NSInteger)calories;

@end

NS_ASSUME_NONNULL_END

