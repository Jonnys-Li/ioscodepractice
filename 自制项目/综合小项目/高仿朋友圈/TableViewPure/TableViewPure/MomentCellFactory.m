//
//  MomentCellFactory.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "MomentCellFactory.h"
#import <UIKit/UIKit.h>
#import "MomentModel.h"
#import "MomentTextCell.h"
#import "MomentSingleImageCell.h"
#import "MomentMultipleImagesCell.h"
static NSString *const kTextCellIdentifier =@"MomentTextCell";
static NSString *const kSingleImageCellIdentifier =@"MomentSingleImageCell";
static NSString *const kMultipleImagesCellIdentifier=@"MomentMultipleImagesCell";


@implementation MomentCellFactory

+(NSString *)cellidentifierForModel:(MomentModel *)model
{
    MomentType type=[model determinType];
    switch (type) {
        case MomentTypeText:
            return kTextCellIdentifier;
        case MomentTypeSingleImage:
            return kSingleImageCellIdentifier;
        case MomentTypeMutipleImage:
            return kMultipleImagesCellIdentifier;
        default:
            return kTextCellIdentifier;
    }
}


+(void)registerCellForTableView:(UITableView *)tableView
{
    [tableView registerClass:[MomentTextCell class] forCellReuseIdentifier:kTextCellIdentifier];
    [tableView registerClass:[MomentSingleImageCell class] forCellReuseIdentifier:kSingleImageCellIdentifier];
    [tableView registerClass:[MomentMultipleImagesCell class] forCellReuseIdentifier:kMultipleImagesCellIdentifier];
}
+(UITableViewCell *)cellForIdentifier:(NSString *)identifier tableView:(UITableView *)tableView indexPath:(NSIndexPath *)indexPath
{
    return [tableView dequeueReusableCellWithIdentifier:identifier forIndexPath:indexPath];
}
@end
