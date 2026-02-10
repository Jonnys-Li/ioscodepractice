//
//  FoodItem.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "FoodItem.h"

@implementation FoodItem

+ (instancetype)foodWithName:(NSString *)name 
                    calories:(NSInteger)calories 
                       carbs:(CGFloat)carbs 
                     protein:(CGFloat)protein 
                         fat:(CGFloat)fat 
                    mealType:(MealType)mealType {
    FoodItem *food = [[FoodItem alloc] init];
    food.name = name;
    food.calories = calories;
    food.carbs = carbs;
    food.protein = protein;
    food.fat = fat;
    food.mealType = mealType;
    food.dateAdded = [NSDate date];
    return food;
}

@end

