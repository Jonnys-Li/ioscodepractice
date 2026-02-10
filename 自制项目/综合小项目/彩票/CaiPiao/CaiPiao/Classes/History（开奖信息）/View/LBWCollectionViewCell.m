//
//  LBWCollectionViewCell.m
//  CaiPiao
//
//  Created by zjs on 2026/1/23.
//

#import "LBWCollectionViewCell.h"
#import <Masonry/Masonry.h>

@interface LBWCollectionViewCell()
@property (nonatomic ,strong)UIImageView *imgView;
@property(nonatomic ,strong)UILabel *lab;

@end


@implementation LBWCollectionViewCell
//在UICOlelctionView里面Cell到标准初始化方法是initWithFrame，没有initWithStyle方法
-(instancetype)initWithFrame:(CGRect)frame
{
    self =[super initWithFrame: frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

-(void)setupUI{
    self.imgView=[[UIImageView alloc]initWithFrame:self.contentView.bounds];
    self.imgView.image=[UIImage systemImageNamed:@"house.fill"];
    self.imgView.contentMode=UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:self.imgView];
    
    
    self.lab=[[UILabel alloc]init];
    self.lab.text=@"WO SHI LE";
    self.lab.backgroundColor=[UIColor redColor];
    
    [self.contentView addSubview:self.lab];
    
    
    
    //设置约束
    
    [self.imgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.contentView.mas_top).offset(10);
        make.left.equalTo(self.contentView.mas_left).offset(10);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-10);
    }];
    
    
    [self.lab mas_makeConstraints:^(MASConstraintMaker * make)
     {
        make.top.equalTo(self.contentView.mas_top).offset(10);
        make.left.equalTo(self.imgView.mas_right).offset(20);
        make.right.equalTo(self.contentView.mas_right).offset(-10);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-10);
    }];
    
}


@end
