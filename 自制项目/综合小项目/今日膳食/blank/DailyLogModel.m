//
//  DailyLogModel.m
//  FastingTracker
//
//  Created by zjs on 2025/12/23.
//

#import "DailyLogModel.h"
#import "FoodItem.h"

@implementation DailyLogModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _foodItems = [NSMutableArray array];
        _caloriesTarget = 2000;
        
        // 初始化宏量营养素目标值
        _carbs = [[NutrientModel alloc] init];
        _carbs.targetAmount = 200.0;
        
        _protein = [[NutrientModel alloc] init];
        _protein.targetAmount = 150.0;
        
        _fat = [[NutrientModel alloc] init];
        _fat.targetAmount = 60.0;
    }
    return self;
}

+ (instancetype)mockDataForToday {
    DailyLogModel *model = [self modelForDate:[NSDate date]];
    
    // 添加一些测试数据
    FoodItem *food1 = [FoodItem foodWithName:@"苹果" calories:80 carbs:20 protein:0.5 fat:0.3 mealType:MealTypeBreakfast];
    FoodItem *food2 = [FoodItem foodWithName:@"鸡蛋" calories:70 carbs:0.6 protein:6 fat:5 mealType:MealTypeBreakfast];
    FoodItem *food3 = [FoodItem foodWithName:@"米饭" calories:130 carbs:28 protein:2.7 fat:0.3 mealType:MealTypeLunch];
    
    [model addFoodItem:food1];
    [model addFoodItem:food2];
    [model addFoodItem:food3];
    
    return model;
}

+ (instancetype)modelForDate:(NSDate *)date {
    DailyLogModel *model = [[DailyLogModel alloc] init];
    model.date = date;
    return model;
}

- (void)addFoodItem:(FoodItem *)foodItem {
    if (foodItem) {
        [self.foodItems addObject:foodItem];
        [self recalculate];
    }
}

- (void)recalculate {
    // 重置当前值
    self.carbs.currentAmount = 0;
    self.protein.currentAmount = 0;
    self.fat.currentAmount = 0;
    NSInteger totalCalories = 0;
    
    // 累加所有食物的营养值
    for (FoodItem *food in self.foodItems) {
        totalCalories += food.calories;
        self.carbs.currentAmount += food.carbs;
        self.protein.currentAmount += food.protein;
        self.fat.currentAmount += food.fat;
    }
    
    // 计算剩余卡路里
    self.caloriesLeft = MAX(0, self.caloriesTarget - totalCalories);
}

@end

