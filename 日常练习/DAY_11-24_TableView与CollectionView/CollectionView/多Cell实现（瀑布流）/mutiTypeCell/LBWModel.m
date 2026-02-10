//
//  LBWModel.m
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import "LBWModel.h"

@implementation LBWModel
+(instancetype)ModelWithType:(LBWCellTYpe)type Title:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL
{
    LBWModel* model=[[LBWModel alloc]init];
    model.type=type;
    model.tittle=title;
    model.subTitle=subTitle;
    model.imgURL=imgURL;
    return model;
}
@end
