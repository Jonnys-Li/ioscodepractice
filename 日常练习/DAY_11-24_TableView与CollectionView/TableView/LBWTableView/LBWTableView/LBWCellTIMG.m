//
//  LBWCellTIMG.m
//  LBWTableView
//
//  Created by zjs on 2026/2/2.
//

#import "LBWCellTIMG.h"
#import <SDWebImage/SDWebImage.h>
#import <Masonry/Masonry.h>
@implementation LBWCellTIMG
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
    self.imgView=[[UIImageView alloc]init];
    self.imgView.contentMode=UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.imgView];
    [self.imgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.edges.equalTo(self.contentView);
        make.height.equalTo(@100);
    }];
}
-(void)CellWithIMGModel:(LBWModel *)model
{
    [self.imgView sd_setImageWithURL:[NSURL URLWithString:model.imgURL]];
    
}

@end
