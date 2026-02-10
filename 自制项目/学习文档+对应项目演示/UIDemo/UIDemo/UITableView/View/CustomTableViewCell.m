//
//  CustomTableViewCell.m
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//

#import "CustomTableViewCell.h"
#import "DataModel.h"
#import <Masonry/Masonry.h>
static NSInteger cellCount=0;
@implementation CustomTableViewCell
-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    if (self=[super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.cellNumber=++cellCount;
        [self setupSubViews];
        
    }
    return self;
}
-(void)setupSubViews
{

    
    self.titleLabel=[[UILabel alloc]init];
    self.titleLabel.font=[UIFont systemFontOfSize:12];
    self.titleLabel.textAlignment=NSTextAlignmentCenter;
    [self.contentView addSubview:self.titleLabel];
    [self.imageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.contentView.mas_top);
        make.left.equalTo(self.contentView.mas_left);
        make.bottom.equalTo(self.contentView.mas_bottom);
        make.height.equalTo(@100);
        
        
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.imageView.mas_bottom).offset(5);
        
    }];
    
    
}
-(void) configureWithModel:(DataModel *)model
{
    self.titleLabel.text=model.title;
    self.contentLabel.text=model.content;
}
-(void)prepareForReuse{
    [super prepareForReuse];
    self.contentLabel.text=nil;
    self.titleLabel.text=nil;
    
}

@end
