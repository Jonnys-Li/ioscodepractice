//
//  WaterfallCell.h
//  FlowLayOut
//
//  Created by zjs on 2026/1/30.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface WaterfallCell : UICollectionViewCell

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *colorView;

- (void)configureWithTitle:(NSString *)title color:(UIColor *)color;

@end

NS_ASSUME_NONNULL_END
