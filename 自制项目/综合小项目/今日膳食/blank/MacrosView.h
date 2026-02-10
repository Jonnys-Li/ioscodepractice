//
//  MacrosView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>
@class NutrientModel;

NS_ASSUME_NONNULL_BEGIN

@interface MacrosView : UIView

- (void)updateWithCarbs:(NutrientModel *)carbs 
                protein:(NutrientModel *)protein 
                    fat:(NutrientModel *)fat;

@end

NS_ASSUME_NONNULL_END

