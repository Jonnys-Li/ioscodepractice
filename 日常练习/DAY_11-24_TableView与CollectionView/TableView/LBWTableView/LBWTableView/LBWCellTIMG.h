//
//  LBWCellTIMG.h
//  LBWTableView
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface LBWCellTIMG : UITableViewCell
@property(nonatomic,strong)UIImageView *imgView;
-(void)CellWithIMGModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
