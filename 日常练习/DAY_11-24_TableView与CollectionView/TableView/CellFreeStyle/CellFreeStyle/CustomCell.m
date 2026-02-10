//
//  CustomCell.m
//  CellFreeStyle
//
//  Created by zjs on 2026/1/20.
//

#import "CustomCell.h"
#import <Masonry/Masonry.h>
@interface CustomCell()
@property(nonatomic,strong)UIImageView *CustomImageView;
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UILabel *price;
@property(nonatomic,strong)UILabel *buyLabel;

@end

@implementation CustomCell
-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
   
    if (self=[super initWithStyle:style reuseIdentifier:@"cellID"]) {
        NSLog(@"111");
       

              
    }return self;
}
-(void)layoutSubviews
{
    CGFloat space=10;
    [super layoutSubviews];
    self.CustomImageView=[[UIImageView alloc]init];
//        self.CustomImageView.backgroundColor=[UIColor clearColor];
    UIImage *img=[UIImage systemImageNamed:@"house.fill"];
    self.CustomImageView.image=img;
    [self.contentView addSubview:self.CustomImageView];
    
    [self.CustomImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.left.equalTo(self.contentView).offset(space);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-space);
        make.width.equalTo(@80);
    }];
    
    self.titleLabel=[[UILabel alloc]init];
    self.titleLabel.textColor=[UIColor orangeColor];
    self.titleLabel.text=@"WO SHI LE";
    [self.contentView addSubview:self.titleLabel];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.contentView).offset(space);
        make.left.equalTo(self.CustomImageView.mas_right).offset(space);
    }];
    
    
    self.price=[[UILabel alloc]init];
    self.price.textColor=[UIColor blueColor];
    [self.contentView addSubview:self.price];
    
    
    self.buyLabel=[[UILabel alloc]init];
    self.buyLabel.textAlignment=NSTextAlignmentRight;
    self.buyLabel.textColor=[UIColor lightGrayColor];
    self.buyLabel.font=[UIFont systemFontOfSize:14];
    [self.contentView addSubview:self.buyLabel];
    
    
    
}
@end
