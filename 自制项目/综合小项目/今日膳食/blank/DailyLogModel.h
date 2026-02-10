//
//  DailyLogModel.h
//  FastingTracker
//
//  Created by zjs on 2025/12/23.
//

#import <Foundation/Foundation.h>
#import "NutrientModel.h"

@class FoodItem;

NS_ASSUME_NONNULL_BEGIN

@interface DailyLogModel : NSObject

@property (nonatomic, strong) NSDate *date;
@property (nonatomic, assign) NSInteger caloriesLeft;
@property (nonatomic, assign) NSInteger caloriesTarget;
@property (nonatomic, strong) NutrientModel *carbs;
@property (nonatomic, strong) NutrientModel *protein;
@property (nonatomic, strong) NutrientModel *fat;
@property (nonatomic, strong) NSMutableArray<FoodItem *> *foodItems; // 存储添加的食物

+ (instancetype)mockDataForToday;
+ (instancetype)modelForDate:(NSDate *)date;

// 添加食物并更新数据
- (void)addFoodItem:(FoodItem *)foodItem;

// 重新计算所有数据
- (void)recalculate;

@end

NS_ASSUME_NONNULL_END

