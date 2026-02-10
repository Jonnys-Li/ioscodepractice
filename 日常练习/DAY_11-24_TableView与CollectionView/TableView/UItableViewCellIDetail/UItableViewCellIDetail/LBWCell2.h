//
//  LBWCell2.h
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"

NS_ASSUME_NONNULL_BEGIN

// 图片在左侧的 Cell 类型
@interface LBWCell2 : UITableViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *subTitleLabel;
@property(nonatomic,strong)UIImageView *netimgView;
-(void)CellWithModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
