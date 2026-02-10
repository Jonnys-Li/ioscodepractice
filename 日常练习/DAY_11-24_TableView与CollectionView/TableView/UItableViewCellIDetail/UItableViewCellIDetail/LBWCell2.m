//
//  LBWCell2.m
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import "LBWCell2.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@implementation LBWCell2

-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self=[super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUI];
    }
    return self;
}

-(void)setupUI
{
    self.titleLabel=[[UILabel alloc]init];
    self.subTitleLabel=[[UILabel alloc]init];
    self.netimgView=[[UIImageView alloc]init];
    self.titleLabel.font=[UIFont systemFontOfSize:15];
    self.titleLabel.textColor=[UIColor systemBlueColor];
    self.subTitleLabel.numberOfLines=0;
    self.subTitleLabel.font=[UIFont systemFontOfSize:15];
    self.subTitleLabel.textColor=[UIColor darkGrayColor];
    self.netimgView.contentMode=UIViewContentModeScaleAspectFit;
    self.netimgView.backgroundColor=[UIColor lightGrayColor];
    
    [self.contentView addSubview:self.netimgView];
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.subTitleLabel];
    
    // 图片在左侧
    [self.netimgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.left.bottom.equalTo(self.contentView).insets(UIEdgeInsetsMake(10, 10, 10, 0));
        make.width.height.equalTo(@80);
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker*make)
     {
        make.top.equalTo(self.contentView).offset(10);
        make.left.equalTo(self.netimgView.mas_right).offset(10);
        make.right.equalTo(self.contentView).offset(-10);
    }];
    
    [self.subTitleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(10);
        make.left.equalTo(self.netimgView.mas_right).offset(10);
        make.right.bottom.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 0, 10, 10));
    }];
}

-(void)CellWithModel:(LBWModel*)model
{
    self.titleLabel.text=model.title;
    self.subTitleLabel.text=model.subTitle;
    [self.netimgView sd_setImageWithURL:[NSURL URLWithString:model.imgURL]];
}

@end
