//
//  LBWCellFactory.m
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import "LBWCellFactory.h"
#import <UIKit/UIKit.h>
#import "LBWUITableViewCell.h"


@implementation LBWCellFactory
+(void)registerCellsForTableView:(UITableView *)tableView
{
    //注册所有的类型的Cell
    [tableView registerClass:[LBWUITableViewCell class] forCellReuseIdentifier:[self reuseIdentifierForCellType:CellTypeText]];
    
    [tableView registerClass:[LBWUITableViewCell class] forCellReuseIdentifier:[self reuseIdentifierForCellType:CellTypeImage]];
    
    [tableView registerClass:[LBWUITableViewCell class] forCellReuseIdentifier:[self reuseIdentifierForCellType:CellTypeLong]];
    
}

+(LBWUITableViewCell *)cellForTableView:(UITableView *)tableView atIndexPath:(NSIndexPath *)indexPath withModel:(LBWModel *)model
{
    NSString *reuseidentifier=[self reuseIdentifierForCellType:model.celltype];
    LBWUITableViewCell *cell=[tableView dequeueReusableCellWithIdentifier:reuseidentifier forIndexPath:indexPath];
    
    [cell configWithModel:model];
    return cell;
}


+(NSString *)reuseIdentifierForCellType:(CellType)cellType
{
    switch (cellType) {
        case CellTypeText:
            return @"LBWTextID";
        case CellTypeImage:
            return @"LBWImageID";
        case CellTypeLong:
            return @"LBWLongID";
            
        default:
            return @"LBWTextID";
    }
}
//改造完工厂，运行发现cell都一样，所以我们要开始预存高度，自定义高度


+(CGFloat)heightForModel:(LBWModel *)model atIndexPath:(NSIndexPath *)indexPath tableView:(UITableView *)tableView
{
    // 直接计算基础高度（提取自LBWCellHeightCache的逻辑）
    CGFloat baseHeight=0;
    
    switch (model.celltype) {
        case CellTypeText:
            baseHeight=80.0;
            break;
        case CellTypeImage:
            baseHeight=200.0;
            break;
        case CellTypeLong:
            baseHeight=150.0;
            break;
        default:
            baseHeight =80.0;
            break;
    }
    
    // 根据内容动态调整高度
    if (model.content.length >0) {
        CGFloat contentWidth=tableView.bounds.size.width -20 -80 -30;//减去左右边距和图片宽度
        if (model.celltype==CellTypeText) {
            contentWidth =tableView.bounds.size.width -20;
        }
        NSDictionary *attributes=@{
            NSFontAttributeName:[UIFont systemFontOfSize:14]
        };
        CGRect contentRect=[model.content boundingRectWithSize:CGSizeMake(contentWidth, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:attributes context:nil];
        CGFloat contentHeight=ceil(contentRect.size.height);
        CGFloat titleHeight=20;
        CGFloat spacing=20;
        CGFloat dynamicHeight=titleHeight +contentHeight +spacing;
        
        baseHeight=MAX(baseHeight,MIN(dynamicHeight, baseHeight*2));
    }
    
    return baseHeight;
}

// 获取基础估算高度（用于自动高度时的估算）
+(CGFloat)estimatedHeightForModel:(LBWModel *)model
{
    CGFloat baseHeight=0;
    
    switch (model.celltype) {
        case CellTypeText:
            baseHeight=80.0;
            break;
        case CellTypeImage:
            baseHeight=200.0;
            break;
        case CellTypeLong:
            baseHeight=150.0;
            break;
        default:
            baseHeight =80.0;
            break;
    }
    
    return baseHeight;
}
@end
