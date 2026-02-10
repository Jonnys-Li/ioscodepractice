//
//  LBWCell3.h
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"

NS_ASSUME_NONNULL_BEGIN

// 无图片的 Cell 类型
@interface LBWCell3 : UITableViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *subTitleLabel;
-(void)CellWithModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
