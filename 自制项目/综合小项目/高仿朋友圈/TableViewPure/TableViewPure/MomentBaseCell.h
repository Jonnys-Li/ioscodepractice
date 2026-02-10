//
//  MomentBaseCell.h
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import <UIKit/UIKit.h>
#import "MomentModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface MomentBaseCell : UITableViewCell
@property(nonatomic,strong)UIImageView *avatarImageView;
@property (nonatomic,strong)UILabel *userNameLabel;
@property(nonatomic,strong)UILabel *timeLabel;
@property (nonatomic,strong)UILabel *contentLabel;

//配置数据
-(void) configureWithModel:(MomentModel *)model;

//计算高度
+(CGFloat) heightForModel:(MomentModel *)model width:(CGFloat) width;

@end

NS_ASSUME_NONNULL_END
