//
//  LBWModel.m
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import "LBWModel.h"

@implementation LBWModel
+(instancetype)modelWithTitle:(NSString *)title content:(NSString *)content imgURL:(NSString *)imgURL celltype:(CellType)celltype
{
    LBWModel *model=[[LBWModel alloc]init];
    model.title=title;
    model.content=content;
    model.imgURL=imgURL;
    model.celltype=celltype;
    return model;
}
@end
