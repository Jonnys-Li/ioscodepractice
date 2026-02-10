//
//  LBWCell.m
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//
/*
 
 @interface LBWCell : UITableViewCell
 @property(nonatomic,strong)UILabel *titleLabel;
 @property(nonatomic,strong)UILabel *subTitleLabel;
 @property(nonatomic,strong)UIImageView *netimgView;

 @end
 */
#import "LBWCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>
@implementation LBWCell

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
    self.titleLabel.textColor=[UIColor systemRedColor];
    self.subTitleLabel.numberOfLines=0;
    self.subTitleLabel.font=[UIFont systemFontOfSize:15];
    self.subTitleLabel.textColor=[UIColor lightGrayColor];
    self.netimgView.contentMode=UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.subTitleLabel];
    [self.contentView addSubview:self.netimgView];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker*make)
     {
        make.top.left.equalTo(self.contentView).offset(10);
    }];
    
    [self.subTitleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(10);
        make.left.bottom.equalTo(self.contentView);
    }];
    [self.netimgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.right.bottom.equalTo(self.contentView);
        make.left.equalTo(self.subTitleLabel.mas_right).offset(10);
        make.width.height.equalTo(@80);
        
    }];
    
}
-(void)CellWithModel:(LBWModel*)model
{
    self.titleLabel.text=model.title;
    self.subTitleLabel.text=model.subTitle;
    [self.netimgView sd_setImageWithURL:[NSURL URLWithString:model.imgURL]];
}
@end
