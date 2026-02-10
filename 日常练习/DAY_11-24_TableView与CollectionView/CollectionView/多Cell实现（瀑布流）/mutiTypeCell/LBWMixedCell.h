//
//  LBWMixedCell.h
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//
#import "LBWModel.h"
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWMixedCell : UICollectionViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *subTitleLabel;
@property(nonatomic,strong)UIImageView *NetImageView;
-(void)CellWithMixModel:(LBWModel*)model;

@end

NS_ASSUME_NONNULL_END
