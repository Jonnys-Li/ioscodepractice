//
//  LBWTextCell.h
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface LBWTextCell : UICollectionViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *subTitleLabel;
-(void)CellWithTxtModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
