//
//  MealTypeCell.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>
#import <Masonry/Masonry.h>
#import "DietRecord.h"

NS_ASSUME_NONNULL_BEGIN

@class MealTypeCell;

@protocol MealTypeCellDelegate <NSObject>

- (void)mealTypeCell:(MealTypeCell *)cell didSelectType:(MealType)type;

@end

@interface MealTypeCell : UIView

@property (nonatomic, weak) id<MealTypeCellDelegate> delegate;
@property (nonatomic, assign) MealType selectedType;

- (instancetype)init;
- (void)setSelectedType:(MealType)type;
- (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END

