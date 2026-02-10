//
//  LBWCell.h
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface LBWCell : UITableViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *subTitleLabel;
@property(nonatomic,strong)UIImageView *netimgView;
-(void)CellWithModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
