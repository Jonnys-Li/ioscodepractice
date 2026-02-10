//
//  DietRecord.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "DietRecord.h"

@implementation DietRecord

+ (NSString *)getTableName {
    return @"DietRecord";
}

+ (NSString *)getPrimaryKey {
    return @"rowid";
}

- (instancetype)init {
    self = [super init];
    if (self) {
        self.createTime = [NSDate date];
        self.mealTime = [NSDate date];
        self.mealType = -1;  // 未选择
        self.dietType = -1;  // 未选择
        self.foodTaste = -1; // 未选择
        self.foodDetail = @"";
    }
    return self;
}

@end



