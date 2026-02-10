//
//  LBWImageCell.m
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import "LBWImageCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@implementation LBWImageCell
-(instancetype)initWithFrame:(CGRect)frame
{
    self=[super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}
-(void)setupUI
{
    self.NetImageView=[[UIImageView alloc]init];
    self.NetImageView.contentMode=UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.NetImageView];
    [self.NetImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.edges.equalTo(self.contentView);
    }];
    
}
-(void)CellWithImgModel:(LBWModel*)model
{
    [self.NetImageView sd_setImageWithURL:[NSURL URLWithString:model.imgURL]];
}

@end
