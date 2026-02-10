//
//  FoodInputManager.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class FoodItem;

typedef NS_ENUM(NSInteger, FoodInputMode) {
    FoodInputModeQuick,    // 快速添加（只需名称和卡路里）
    FoodInputModeDetailed  // 详细添加（所有字段）
};

NS_ASSUME_NONNULL_BEGIN

@protocol FoodInputManagerDelegate <NSObject>

- (void)foodInputManagerDidAddFood:(FoodItem *)food;

@end

@interface FoodInputManager : NSObject

@property (nonatomic, weak) id<FoodInputManagerDelegate> delegate;

- (void)showFoodInputWithMealType:(NSInteger)mealType
                            mode:(FoodInputMode)mode
              fromViewController:(UIViewController *)viewController;
@end

NS_ASSUME_NONNULL_END

