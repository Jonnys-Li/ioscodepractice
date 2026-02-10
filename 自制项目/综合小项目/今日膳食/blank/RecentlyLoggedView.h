//
//  RecentlyLoggedView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol RecentlyLoggedViewDelegate <NSObject>

- (void)recentlyLoggedViewDidTapAddButton:(NSString *)mealTypeName;

@end

@interface RecentlyLoggedView : UIView

@property (nonatomic, weak) id<RecentlyLoggedViewDelegate> delegate;

- (void)updateMealTypeName:(NSString *)mealTypeName;

@end

NS_ASSUME_NONNULL_END

