//
//  NutrientModel.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "NutrientModel.h"

@implementation NutrientModel

- (CGFloat)progress {
    if (self.targetAmount <= 0) {
        return 0.0;
    }
    return MIN(1.0, self.currentAmount / self.targetAmount);
}

@end

