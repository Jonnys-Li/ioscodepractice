//
//  MealTypeSelectorView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MealTypeSelectorViewDelegate <NSObject>

- (void)mealTypeSelectorDidSelectIndex:(NSInteger)index;

@end

@interface MealTypeSelectorView : UIView

@property (nonatomic, weak) id<MealTypeSelectorViewDelegate> delegate;
@property (nonatomic, assign) NSInteger selectedIndex;

- (instancetype)initWithFrame:(CGRect)frame;
- (void)updateSelectedIndex:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END

