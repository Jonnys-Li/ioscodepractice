//
//  LBWSubTagTableViewCell.m
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import "LBWSubTagTableViewCell.h"
#import <SDWebImage/SDWebImage.h>
#import <Masonry/Masonry.h>
/*
 @interface LBWSubTagTableViewCell : UITableViewCell
 @property(nonatomic,strong)UILabel *titleLabel;
 @property(nonatomic,strong)UILabel *tintLabel;
 @property(nonatomic,strong)UIImageView *NetImgView;
 -(void)CellWithModel:(LBWSubTagModel*)model;
 @end

 */
@implementation LBWSubTagTableViewCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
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
    self.tintLabel=[[UILabel alloc]init];
    self.NetImgView=[[UIImageView alloc]init];
    
    self.titleLabel.font=[UIFont boldSystemFontOfSize:12];
    self.titleLabel.textColor=[UIColor blackColor];
    self.titleLabel.numberOfLines=0;
    
    self.tintLabel.numberOfLines=0;
    self.tintLabel.font=[UIFont systemFontOfSize:12];
    self.tintLabel.textColor=[UIColor brownColor];
    
    [self.contentView addSubview:self.titleLabel];
    [self.contentView addSubview:self.tintLabel];
    [self.contentView addSubview:self.NetImgView];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.top.equalTo(self.contentView).offset(10);
    }];
    [self.tintLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.greaterThanOrEqualTo(self.titleLabel.mas_bottom).offset(10);
        make.bottom.equalTo(self.contentView).offset(-10);
        make.left.equalTo(self.contentView).offset(10);
    }];
    [self.NetImgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.right.bottom.equalTo(self.contentView);
        make.left.equalTo(self.titleLabel.mas_right).offset(10);
        make.width.height.equalTo(@100);
        
    }];
    
}
-(void)CellWithModel:(LBWSubTagModel *)model
{
    self.titleLabel.text = model.title;
    self.tintLabel.text = model.hint;
    NSLog(@"正在加载图片地址: %@", model.image_url);
    // 此时 image_url 已经是准准的图片地址字符串了
    NSURL *url = [NSURL URLWithString:model.image_url];
    
    // 使用占位图是个好习惯，防止加载时一片空白
    [self.NetImgView sd_setImageWithURL:url placeholderImage:[UIImage systemImageNamed:@"house.fill"]];
}

@end
