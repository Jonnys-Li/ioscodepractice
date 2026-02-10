//
//  LBWCellFactory.h
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"
NS_ASSUME_NONNULL_BEGIN
@class LBWUITableViewCell;
@interface LBWCellFactory : NSObject


//注册所有cell类型到tableView
+(void)registerCellsForTableView:(UITableView *)tableView;


//根据model创建对应的cell

+(LBWUITableViewCell *)cellForTableView:(UITableView *)tableView atIndexPath:(NSIndexPath *)indexPath withModel:(LBWModel *)model;


+(NSString *) reuseIdentifierForCellType:(CellType)cellType;

+(CGFloat)heightForModel:(LBWModel *)model atIndexPath:(NSIndexPath *)indexPath tableView:(UITableView *)tableView;

// 获取基础估算高度（用于自动高度时的估算）
+(CGFloat)estimatedHeightForModel:(LBWModel *)model;



@end

NS_ASSUME_NONNULL_END
