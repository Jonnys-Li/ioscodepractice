//
//  DietTypeCell.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>
#import "DietRecord.h"

NS_ASSUME_NONNULL_BEGIN

@class DietTypeCell;

@protocol DietTypeCellDelegate <NSObject>

- (void)dietTypeCell:(DietTypeCell *)cell didSelectType:(DietType)type;

@end

@interface DietTypeCell : UIView

@property (nonatomic, weak) id<DietTypeCellDelegate> delegate;
@property (nonatomic, assign) DietType selectedType;

- (instancetype)init;
- (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END
