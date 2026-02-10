//
//  FoodCardCell.h
//  blank
//
//  Created by zjs on 2025/12/26.
//

// FoodCardCell.h
#import <UIKit/UIKit.h>

@interface FoodCardCell : UICollectionViewCell

// UI 组件声明
@property (nonatomic, strong) UIView *cardContainerView;
@property (nonatomic, strong) UIImageView *foodImageView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIStackView *iconStackView;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) UIView *timelineDot;
@property (nonatomic, strong) UIView *timelineLineTop;
@property (nonatomic, strong) UIView *timelineLineBottom;

// 进度条相关
@property (nonatomic, strong) UIView *progressOverlay;
@property (nonatomic, strong) UILabel *progressLabel;

- (void)configureWithImage:(UIImage *)image
                     title:(NSString *)title
                  progress:(CGFloat)progress
                      time:(NSString *)time
                isFirstRow:(BOOL)isFirstRow
                 isLastRow:(BOOL)isLastRow;

@end
