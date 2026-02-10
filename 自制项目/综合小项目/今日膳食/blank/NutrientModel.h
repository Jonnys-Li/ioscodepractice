//
//  NutrientModel.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NutrientModel : NSObject

@property (nonatomic, assign) CGFloat currentAmount;
@property (nonatomic, assign) CGFloat targetAmount;

- (CGFloat)progress; // 返回 0.0 到 1.0 的进度值

@end

NS_ASSUME_NONNULL_END

