//
//  LBWUITableViewCell.h
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface LBWUITableViewCell : UITableViewCell
@property(nonatomic,strong) UILabel *title;
@property(nonatomic,strong)UILabel *content;
@property(nonatomic,strong)UIImageView *imgView;
-(void)configWithModel:(LBWModel *)model;
@end

NS_ASSUME_NONNULL_END
