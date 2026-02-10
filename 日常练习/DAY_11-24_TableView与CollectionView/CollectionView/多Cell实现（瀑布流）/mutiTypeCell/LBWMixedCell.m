//
//  LBWMixedCell.m
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import "LBWMixedCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@implementation LBWMixedCell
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
    
    self.titleLabel=[[UILabel alloc]init];
    self.subTitleLabel=[[UILabel alloc]init];
    self.NetImageView=[[UIImageView alloc]init];
    self.titleLabel.textColor=[UIColor systemRedColor];
    self.subTitleLabel.textColor=[UIColor systemGrayColor];
    self.titleLabel.font=[UIFont systemFontOfSize:18];
    self.titleLabel.numberOfLines=0;
    self.subTitleLabel.numberOfLines=0;
    self.subTitleLabel.font=[UIFont systemFontOfSize:15];
    self.NetImageView.contentMode= UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.subTitleLabel];
    [self.contentView addSubview:self.NetImageView];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.left.equalTo(self.contentView).offset(10);
    }];
    [self.subTitleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(10);
        make.bottom.left.equalTo(self.contentView);
    }];
    [self.NetImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.right.bottom.equalTo(self.contentView);
        make.left.equalTo(self.titleLabel.mas_right).offset(10);
        make.width.height.equalTo(@60);
    }];
    
}
-(void)CellWithMixModel:(LBWModel*)model
{
    self.titleLabel.text=model.tittle;
    self.subTitleLabel.text=model.subTitle;
    [self.NetImageView sd_setImageWithURL:[NSURL URLWithString:model.imgURL]];
}

@end
