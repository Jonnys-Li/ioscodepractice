//
//  MomentCellFactory.h
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "MomentModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface MomentCellFactory : NSObject
//根据模型返回cell identifier
+(NSString *) cellidentifierForModel:(MomentModel *)model;


//根据identifier注册cell
+ (void)registerCellForTableView:(UITableView *)tableView;

//根据identifier创建cell
+(UITableViewCell *)cellForIdentifier:(NSString *)identifier tableView:(UITableView*)tableView indexPath:(NSIndexPath *)indexPath;

@end

NS_ASSUME_NONNULL_END
