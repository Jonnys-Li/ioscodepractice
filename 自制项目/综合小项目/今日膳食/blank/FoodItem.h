//
//  FoodItem.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, MealType) {
    MealTypeBreakfast = 1,
    MealTypeLunch = 2,
    MealTypeDinner = 3,
    MealTypeSnack = 4
};

@interface FoodItem : NSObject

@property (nonatomic, strong) NSString *name;
@property (nonatomic, assign) NSInteger calories;
@property (nonatomic, assign) CGFloat carbs;      // 克
@property (nonatomic, assign) CGFloat protein;    // 克
@property (nonatomic, assign) CGFloat fat;        // 克
@property (nonatomic, assign) MealType mealType;
@property (nonatomic, strong) NSDate *dateAdded;

+ (instancetype)foodWithName:(NSString *)name 
                    calories:(NSInteger)calories 
                       carbs:(CGFloat)carbs 
                     protein:(CGFloat)protein 
                         fat:(CGFloat)fat 
                    mealType:(MealType)mealType;

@end

NS_ASSUME_NONNULL_END

