//
//  MomentBaseCell.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "MomentBaseCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@implementation MomentBaseCell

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
    //头像
    self.avatarImageView=[[UIImageView alloc]init];
    self.avatarImageView.layer.cornerRadius=20;
    self.avatarImageView.layer.masksToBounds=YES;
    self.avatarImageView.backgroundColor=[UIColor lightGrayColor];
    [self.contentView addSubview:self.avatarImageView];
    
    //用户名
    self.userNameLabel=[[UILabel alloc]init];
    self.userNameLabel.font=[UIFont boldSystemFontOfSize:16];
    self.userNameLabel.textColor=[UIColor blackColor];
    [self.contentView addSubview:self.userNameLabel];
    
    //时间
    self.timeLabel=[[UILabel alloc]init];
    self.timeLabel.font=[UIFont systemFontOfSize:12];
    self.timeLabel.textColor=[UIColor grayColor];
    [self.contentView addSubview:self.timeLabel];
    
    //内容
    self.contentLabel=[[UILabel alloc]init];
    self.contentLabel.font=[UIFont systemFontOfSize:15];
    self.contentLabel.textColor =[UIColor blackColor];
    self.contentLabel.numberOfLines=0;
    [self.contentView addSubview:self.contentLabel];
    
    
    //布局
    [self.avatarImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.top.equalTo(self.contentView).offset(15);
        make.width.height.equalTo(@40);
    }];
    [self.userNameLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.avatarImageView.mas_right).offset(10);
        make.top.equalTo(self.avatarImageView);
        make.right.lessThanOrEqualTo(self.contentView).offset(-15);
    }];
    [self.timeLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.userNameLabel);
        make.top.equalTo(self.userNameLabel.mas_bottom).offset(5);
        make.right.lessThanOrEqualTo(self.contentView).offset(-15);
    }];
    [self.contentLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.avatarImageView);
        make.top.equalTo(self.avatarImageView.mas_bottom).offset(15);
        make.right.equalTo(self.contentView).offset(-15);
    }];
}
-(void)configureWithModel:(MomentModel *)model
{
    self.userNameLabel.text=model.userName;
    self.timeLabel.text=model.timeString;
    self.contentLabel.text=model.content;
    if (model.avatarUrl.length >0) {
        [self.avatarImageView sd_setImageWithURL:[NSURL URLWithString:model.avatarUrl]placeholderImage:nil];
    }
}
+(CGFloat)heightForModel:(MomentModel *)model width:(CGFloat)width
{
    CGFloat baseHeight=15+40+15;//顶部间距+头像高度+间距
    if (model.content.length >0) {
        CGFloat contentWidth =width -15 -15;//左右间距
        CGSize contentSize =[model.content boundingRectWithSize:CGSizeMake(contentWidth, CGFLOAT_MAX) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:15]} context:nil].size;
        baseHeight +=contentSize.height +15;
    }else
    {
        baseHeight+=15;//底部间距
    }
    
    
    return baseHeight;
}

@end
