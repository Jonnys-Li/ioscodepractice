//
//  CustomCollectionViewCell.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//

#import "CustomCollectionViewCell.h"
#import <Masonry/Masonry.h>
@implementation CustomCollectionViewCell
-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame]) {
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    self.imageView=[[UIImageView alloc]init];
    self.imageView.contentMode=UIViewContentModeScaleAspectFill;
    self.imageView.clipsToBounds=YES;
    self.imageView.backgroundColor=[UIColor lightGrayColor];
    [self.contentView addSubview:self.imageView];
    
    self.titleLabel=[[UILabel alloc]init];
    self.titleLabel.font=[UIFont systemFontOfSize: 12];
    self.titleLabel.textAlignment=NSTextAlignmentCenter;
    [self.contentView addSubview:self.titleLabel];
    
//    [self.imageView mas_makeConstraints:^(MASConstraintMaker *make)
//     {
//
//    }]
}

-(void)configureWithTitle:(NSString *)title{
    self.titleLabel.text=title;
    
}
-(void)prepareForReuse{
    [super prepareForReuse];
    self.imageView.image=nil;
    self.titleLabel.text=nil;
    
}
@end
