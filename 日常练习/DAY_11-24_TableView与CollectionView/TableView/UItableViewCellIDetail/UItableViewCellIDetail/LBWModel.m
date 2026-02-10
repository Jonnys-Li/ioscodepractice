//
//  LBWModel.m
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import "LBWModel.h"

@implementation LBWModel
+(instancetype)ModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL
{
    return [self ModelWithTitle:title SubTitle:subTitle ImgURL:imgURL CellType:LBWCellTypeDefault];
}

+(instancetype)ModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL CellType:(LBWCellType)cellType
{
    LBWModel *model=[[LBWModel alloc]init];
    model.title=title;
    model.subTitle=subTitle;
    model.imgURL=imgURL;
    model.cellType=cellType;
    return model;
}


@end
