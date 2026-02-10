//
//  FoodTasteCell.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>
#import "DietRecord.h"

NS_ASSUME_NONNULL_BEGIN

@class FoodTasteCell;

@protocol FoodTasteCellDelegate <NSObject>

- (void)foodTasteCell:(FoodTasteCell *)cell didSelectTaste:(FoodTaste)taste;

@end

@interface FoodTasteCell : UIView

@property (nonatomic, weak) id<FoodTasteCellDelegate> delegate;
@property (nonatomic, assign) FoodTaste selectedTaste;

- (instancetype)init;
- (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END

