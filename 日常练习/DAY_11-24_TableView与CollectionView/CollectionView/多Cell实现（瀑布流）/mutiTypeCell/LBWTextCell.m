//
//  LBWTextCell.m
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import "LBWTextCell.h"
#import <Masonry/Masonry.h>

@implementation LBWTextCell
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
    self.titleLabel.textColor=[UIColor systemRedColor];
    self.subTitleLabel.textColor=[UIColor systemGrayColor];
    self.titleLabel.font=[UIFont systemFontOfSize:18];
    self.subTitleLabel.numberOfLines=0;
    self.subTitleLabel.font=[UIFont systemFontOfSize:15];
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.subTitleLabel];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.left.equalTo(self.contentView).offset(10);
    }];
    [self.subTitleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(10);
        make.bottom.left.equalTo(self.contentView);
    }];
    
    
}
-(void)CellWithTxtModel:(LBWModel*)model
{
    self.titleLabel.text=model.tittle;
    self.subTitleLabel.text=model.subTitle;
}

@end
