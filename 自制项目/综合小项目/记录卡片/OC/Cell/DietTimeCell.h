//
//  DietTimeCell.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class DietTimeCell;

@protocol DietTimeCellDelegate <NSObject>

@optional
- (void)dietTimeCell:(DietTimeCell *)cell didSelectTime:(NSDate *)date;

@end

@interface DietTimeCell : UIView

@property (nonatomic, weak) id<DietTimeCellDelegate> delegate;
@property (nonatomic, strong) NSDate *selectedDate;

- (instancetype)init;
- (CGFloat)cellHeight;

@end

NS_ASSUME_NONNULL_END


