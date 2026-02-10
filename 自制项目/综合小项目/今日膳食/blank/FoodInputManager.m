//
//  FoodInputManager.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "FoodInputManager.h"
#import "FoodItem.h"
IB_DESIGNABLE
@interface FoodInputManager ()

@end

@implementation FoodInputManager


- (void)showFoodInputWithMealType:(NSInteger)mealType
                            mode:(FoodInputMode)mode
              fromViewController:(UIViewController *)viewController {
    
    // 1. 定义餐食名称映射
    NSArray *mealTypes = @[@"All", @"Breakfast", @"Lunch", @"Dinner", @"Snack"];
    NSString *mealTypeName = (mealType >= 0 && mealType < mealTypes.count) ? mealTypes[mealType] : @"Food";

    // 2. 创建 Alert 弹窗
    NSString *title = (mode == FoodInputModeQuick) ? @"快速添加" : @"详细添加";
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title
                                                                   message:[NSString stringWithFormat:@"添加到 %@", mealTypeName]
                                                            preferredStyle:UIAlertControllerStyleAlert];
    
    // 3. 无论什么模式都需要的：食物名称和卡路里
    [alert addTextFieldWithConfigurationHandler:^(UITextField *t) { t.placeholder = @"食物名称"; }];
    [alert addTextFieldWithConfigurationHandler:^(UITextField *t) {
        t.placeholder = @"卡路里 (kcal)";
        t.keyboardType = UIKeyboardTypeNumberPad;
    }];
    
    // 4. 如果是 Detailed 模式，额外增加三个框
    if (mode == FoodInputModeDetailed) {
        [alert addTextFieldWithConfigurationHandler:^(UITextField *t) { t.placeholder = @"碳水 (g)"; t.keyboardType = UIKeyboardTypeDecimalPad; }];
        [alert addTextFieldWithConfigurationHandler:^(UITextField *t) { t.placeholder = @"蛋白 (g)"; t.keyboardType = UIKeyboardTypeDecimalPad; }];
        [alert addTextFieldWithConfigurationHandler:^(UITextField *t) { t.placeholder = @"脂肪 (g)"; t.keyboardType = UIKeyboardTypeDecimalPad; }];
    }

    [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    
    [alert addAction:[UIAlertAction actionWithTitle:@"添加" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        // 安全获取文本框数据
        NSString *name = alert.textFields[0].text.length > 0 ? alert.textFields[0].text : @"未命名食物";
        NSInteger cals = [alert.textFields[1].text integerValue];
        
        CGFloat carbs = 0, protein = 0, fat = 0;
        
        // 如果是详细模式，按顺序读取 2, 3, 4 号输入框
        if (mode == FoodInputModeDetailed && alert.textFields.count >= 5) {
            carbs = [alert.textFields[2].text floatValue];
            protein = [alert.textFields[3].text floatValue];
            fat = [alert.textFields[4].text floatValue];
        } else {
            // 如果是快速模式，你可以保留你之前的“估算”逻辑，或者简单设为 0
            CGFloat totalGrams = cals / 4.0;
            carbs = totalGrams * 0.4;
            protein = totalGrams * 0.3;
            fat = (cals - carbs * 4 - protein * 4) / 9.0;
        }

        // 5. 生成 FoodItem
        FoodItem *food = [FoodItem foodWithName:name
                                       calories:cals
                                          carbs:carbs
                                        protein:protein
                                            fat:fat
                                       mealType:(MealType)mealType];
        
        // 6. 代理回调
        if ([self.delegate respondsToSelector:@selector(foodInputManagerDidAddFood:)]) {
            [self.delegate foodInputManagerDidAddFood:food];
        }
    }]];
    
    [viewController presentViewController:alert animated:YES completion:nil];
}

@end
