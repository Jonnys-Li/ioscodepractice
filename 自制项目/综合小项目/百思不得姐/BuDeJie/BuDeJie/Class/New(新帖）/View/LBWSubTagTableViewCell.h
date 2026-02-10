//
//  LBWSubTagTableViewCell.h
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import <UIKit/UIKit.h>
#import "LBWSubTagModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface LBWSubTagTableViewCell : UITableViewCell
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *tintLabel;
@property(nonatomic,strong)UIImageView *NetImgView;
-(void)CellWithModel:(LBWSubTagModel*)model;
@end

NS_ASSUME_NONNULL_END
