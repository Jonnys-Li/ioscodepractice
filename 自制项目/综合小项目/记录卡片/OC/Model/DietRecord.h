//
//  DietRecord.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <Foundation/Foundation.h>
#import "LKDBHelper.h"
#import "UIKit/UIKit.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, MealType) {
    MealTypeOne = 0,
    MealTypeTwo = 1
};

typedef NS_ENUM(NSInteger, DietType) {
    DietTypeOne = 0,
    DietTypeTwo = 1,
    DietTypeThree = 2,
    DietTypeFour = 3,
    DietTypeNil = 4
};

typedef NS_ENUM(NSInteger, FoodTaste) {
    FoodTasteTerrible = 0,
    FoodTasteOkay = 1,
    FoodTasteDelicious = 2
};

@interface DietRecord : NSObject

@property (nonatomic, assign) NSInteger rowid;
@property (nonatomic, strong) NSDate *mealTime;           // 用餐时间
@property (nonatomic, assign) MealType mealType;          // 餐食类型（正餐/零食）
@property (nonatomic, assign) DietType dietType;          // 饮食类型
@property (nonatomic, assign) FoodTaste foodTaste;        // 食物味道
@property (nonatomic, strong) NSString *foodDetail;       // 食物详情（可选）
@property (nonatomic, strong) NSDate *createTime;         // 创建时间
@property (nonatomic, strong) UIImage *foodImage;         // 食物图片

@end

NS_ASSUME_NONNULL_END



