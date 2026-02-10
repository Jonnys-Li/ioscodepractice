//
//  LBWModel.m
//  LBWTableView
//
//  Created by zjs on 2026/2/2.
//

#import "LBWModel.h"

@implementation LBWModel

+(instancetype)ImageModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImageURL:(NSString*)imgURL CellType:(CellType)type
{
    LBWModel *model=[[LBWModel alloc]init];
    model.title=title;
    model.subTitle=subTitle;
    model.imgURL=imgURL;
    model.type=type;
    return model;
    
}
@end
