//
//  FoodDetailCell.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class FoodDetailCell;

@protocol FoodDetailCellDelegate <NSObject>

- (void)foodDetailCell:(FoodDetailCell *)cell didChangeText:(NSString *)text;
- (void)foodDetailCellDidTapCamera:(FoodDetailCell *)cell;

@end

@interface FoodDetailCell : UIView

@property (nonatomic, weak) id<FoodDetailCellDelegate> delegate;
@property (nonatomic, strong) NSString *text;
@property (nonatomic, strong) UIImage *foodImage;

- (instancetype)init;
- (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END

