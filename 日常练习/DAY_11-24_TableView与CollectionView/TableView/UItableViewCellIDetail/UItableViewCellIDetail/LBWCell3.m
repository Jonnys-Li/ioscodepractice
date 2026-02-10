//
//  LBWCell3.m
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import "LBWCell3.h"
#import <Masonry/Masonry.h>

@implementation LBWCell3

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
    self.titleLabel.font=[UIFont boldSystemFontOfSize:18];
    self.titleLabel.textColor=[UIColor systemGreenColor];
    self.subTitleLabel.numberOfLines=0;
    self.subTitleLabel.font=[UIFont systemFontOfSize:15];
    self.subTitleLabel.textColor=[UIColor grayColor];
    
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.subTitleLabel];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker*make)
     {
        make.top.left.right.equalTo(self.contentView).insets(UIEdgeInsetsMake(15, 15, 0, 15));
    }];
    
    [self.subTitleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(10);
        make.left.right.bottom.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 15, 15, 15));
    }];
}

-(void)CellWithModel:(LBWModel*)model
{
    self.titleLabel.text=model.title;
    self.subTitleLabel.text=model.subTitle;
}

@end
