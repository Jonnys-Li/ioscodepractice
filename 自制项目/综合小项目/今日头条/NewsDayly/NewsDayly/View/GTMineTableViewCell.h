//
//  GTMineTableViewCell.h
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import <UIKit/UIKit.h>
#import "GTMineitem.h"
NS_ASSUME_NONNULL_BEGIN

@interface GTMineTableViewCell : UITableViewCell
-(void)layoutWithModel:(GTMineItem *)model;
@end

NS_ASSUME_NONNULL_END
