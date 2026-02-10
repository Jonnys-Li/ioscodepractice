//
//  FoodImagesTableView.h
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface FoodImagesTableView : UIView

@property (nonatomic, assign) NSInteger currentMealTypeIndex;

- (instancetype)initWithFrame:(CGRect)frame;
- (void)updateMealTypeIndex:(NSInteger)index;
- (void)reloadData;
- (void)setContentInset:(UIEdgeInsets)contentInset;
// 更新内部tableView的高度，使其能够显示所有内容
- (void) updateCollectionViewHeight;

@end

NS_ASSUME_NONNULL_END

