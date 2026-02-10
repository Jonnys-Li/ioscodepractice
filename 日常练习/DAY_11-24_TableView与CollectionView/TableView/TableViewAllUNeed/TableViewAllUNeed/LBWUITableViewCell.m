//
//  LBWUITableViewCell.m
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import "LBWUITableViewCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

/*
 @interface LBWUITableViewCell : UITableViewCell
 @property(nonatomic,strong) UILabel *title;
 @property(nonatomic,strong)UILabel *content;
 @property(nonatomic,strong)UIImageView *imgView;
 -(void)configWithModel:(LBWModel *)model;
 @end
 */

@implementation LBWUITableViewCell

// 1. 在初始化方法里【只创建一次】控件
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupUIWithReuseIdentifier:reuseIdentifier];
    }
    return self;
}

-(void)setupUIWithReuseIdentifier:(NSString *)reuseIdentifier
{
    self.title=[[UILabel alloc]init];
    self.content=[[UILabel alloc]init];
    self.imgView=[[UIImageView alloc]init];
    self.imgView.contentMode = UIViewContentModeScaleAspectFill;
    self.imgView.clipsToBounds = YES;
    
    self.title.font=[UIFont systemFontOfSize:12];
    self.title.textColor=[UIColor redColor];
    
    self.content.font=[UIFont systemFontOfSize:10];
    self.content.numberOfLines=0;
    
    [self.contentView addSubview:self.title];
    [self.contentView addSubview:self.content];
    [self.contentView addSubview:self.imgView];
    
    // 根据reuseIdentifier一次性设置不同的约束，之后不再修改
    CGFloat space=10;
    CGFloat imageHeight = 110;
    BOOL hideImage = NO;
    BOOL contentToRight = NO;
    
    if ([reuseIdentifier isEqualToString:@"LBWTextID"]) {
        // 无图片，小高度：隐藏图片，内容占满宽度
        hideImage = YES;
        contentToRight = YES;
    } else if ([reuseIdentifier isEqualToString:@"LBWImageID"]) {
        // 有图片，大高度：显示图片，高度200
        hideImage = NO;
        imageHeight = 200;
        contentToRight = NO;
    } else if ([reuseIdentifier isEqualToString:@"LBWLongID"]) {
        // 有图片，小高度：显示图片，高度150
        hideImage = NO;
        imageHeight = 150;
        contentToRight = NO;
    }
    
    self.imgView.hidden = hideImage;
    
    [self.title mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.contentView.mas_top).offset(space);
        make.left.equalTo(self.contentView.mas_left).offset(space);
    }];
    
    [self.content mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.title.mas_bottom).offset(space);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-space);
        make.left.equalTo(self.contentView.mas_left).offset(space);
        if (contentToRight) {
            make.right.equalTo(self.contentView.mas_right).offset(-space);
        } else {
            make.right.equalTo(self.imgView.mas_left).offset(-space);
        }
    }];
    
    [self.imgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.contentView.mas_top).offset(space);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-space);
        make.right.equalTo(self.contentView.mas_right).offset(-space);
        make.width.equalTo(@80);
        make.height.equalTo(@(imageHeight));
    }];
}

-(void)configWithModel:(LBWModel *)model
{
    self.title.text=model.title;
    self.content.text=model.content;
    // 使用 SDWebImage 静默加载，如果 URL 为空或加载失败，自动显示占位图
    UIImage *placeholderImage = [UIImage systemImageNamed:@"house.fill"];
    NSURL *imageURL = model.imgURL.length > 0 ? [NSURL URLWithString:model.imgURL] : nil;
    [self.imgView sd_setImageWithURL:imageURL placeholderImage:placeholderImage];
}

-(void)prepareForReuse
{
    [super prepareForReuse];
    self.title.text=nil;
    self.content.text=nil;
    // SDWebImage 会自动取消之前的图片加载任务，不需要手动清空
    [self.imgView sd_cancelCurrentImageLoad];
}
//做完这些，是不是应该检测一下滚动性能？
@end
