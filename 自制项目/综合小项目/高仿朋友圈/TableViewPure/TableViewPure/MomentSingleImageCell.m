//
//  MomentSingleImageCell.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "MomentSingleImageCell.h"
#import <SDWebImage/SDWebImage.h>
#import <Masonry/Masonry.h>

@implementation MomentSingleImageCell
-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self=[super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupImageView];
    }
    return self;
}

-(void)setupImageView{
    self.contentImageView =[[UIImageView alloc]init];
    self.contentImageView.contentMode=UIViewContentModeScaleAspectFill;
    self.contentImageView.clipsToBounds=YES;
    self.contentImageView.layer.cornerRadius=8;
    self.contentImageView.backgroundColor=[UIColor lightGrayColor];
    [self.contentView addSubview:self.contentImageView];
    
    [self.contentImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.contentLabel);
        make.top.equalTo(self.contentLabel.mas_bottom).offset(10);
        make.width.height.equalTo(@200);
        make.bottom.equalTo(self.contentView).offset(-15);
    }];
}

-(void)configureWithModel:(MomentModel *)model
{
    [super configureWithModel:model];
    if (model.imageUrls.count >0) {
        NSString *imageUrl =model.imageUrls.firstObject;
        [self.contentImageView sd_setImageWithURL:[NSURL URLWithString:imageUrl] placeholderImage:nil options:SDWebImageHighPriority];
    }
}
+(CGFloat)heightForModel:(MomentModel *)model width:(CGFloat)width
{
    CGFloat baseHeight =[super heightForModel:model width:width];
    if (model.imageUrls.count >0) {
        baseHeight+=200+10;//图片高度+间距
    }
    return baseHeight;
}
@end
