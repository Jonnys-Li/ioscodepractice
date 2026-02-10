//
//  GTMineTableViewCell.m
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import "GTMineTableViewCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>
@interface GTMineTableViewCell()
@property(nonatomic,strong)UILabel *NameLabel;
@property(nonatomic,strong)UILabel *AgeLabel;
@property(nonatomic,strong)UILabel *ProfileLabel;
@property(nonatomic,strong)UILabel *BirthdayLabel;
@property(nonatomic,strong)UIImageView * picView;
@end
@implementation GTMineTableViewCell

-(instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self=[super initWithStyle:style reuseIdentifier:reuseIdentifier];
    self.contentView.backgroundColor=[UIColor grayColor];
    if(self)
    {
        [self setupSubViews];
    }
    return self;
}


-(void)setupSubViews{
    self.NameLabel=[[UILabel alloc]init];
    self.NameLabel.font=[UIFont systemFontOfSize:14];
    self.NameLabel.textColor=[UIColor blackColor];
    [self.contentView addSubview:self.NameLabel];
    
    
    self.AgeLabel=[[UILabel alloc]init];
    self.AgeLabel.font=[UIFont systemFontOfSize:14];
    self.AgeLabel.textColor=[UIColor blueColor];
    [self.contentView addSubview:self.AgeLabel];
    
    
    
    self.ProfileLabel=[[UILabel alloc]init];
    self.ProfileLabel.font=[UIFont systemFontOfSize:14];
    self.ProfileLabel.numberOfLines = 3;
    self.ProfileLabel.textColor=[UIColor blueColor];
    [self.contentView addSubview:self.ProfileLabel];
    
    
    
    self.BirthdayLabel=[[UILabel alloc]init];
    self.BirthdayLabel.font=[UIFont systemFontOfSize:14];
    self.BirthdayLabel.textColor=[UIColor redColor];
    [self.contentView addSubview:self.BirthdayLabel];
    
    
    // 头像图片
    self.picView=[[UIImageView alloc]init];
    self.picView.contentMode=UIViewContentModeScaleAspectFill;
    self.picView.clipsToBounds=YES;
    self.picView.backgroundColor=[UIColor lightGrayColor];
    [self.contentView addSubview:self.picView];
    
    // 使用 Masonry 设置约束
        [self.picView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView).offset(15);
            make.centerY.equalTo(self.contentView);
            make.size.mas_equalTo(CGSizeMake(60, 60));
        }];
        
        [self.NameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.picView.mas_right).offset(15);
            make.top.equalTo(self.contentView).offset(10);
            make.right.equalTo(self.contentView).offset(-15);
        }];
        
        [self.AgeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.NameLabel);
            make.top.equalTo(self.NameLabel.mas_bottom).offset(5);
            make.right.equalTo(self.NameLabel);
        }];
        
        [self.ProfileLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.NameLabel);
            make.top.equalTo(self.AgeLabel.mas_bottom).offset(5);
            make.right.equalTo(self.NameLabel);
        }];
        
        [self.BirthdayLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.NameLabel);
            make.top.equalTo(self.ProfileLabel.mas_bottom).offset(5);
            make.right.equalTo(self.NameLabel);
            make.bottom.lessThanOrEqualTo(self.contentView).offset(-10);
        }];
    
}

-(void)layoutWithModel:(GTMineItem *)model
{
    self.NameLabel.text=model.Myname;
    self.AgeLabel.text=[NSString stringWithFormat:@"%ld岁",(long)model.age];
    self.ProfileLabel.text=model.profile;
    //用静态变量和单例去FormatterNSdate转换为数组形式，节省性能
    static NSDateFormatter *sharedFormatter;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedFormatter=[[NSDateFormatter alloc]init];
        sharedFormatter.dateFormat=@"yyyy-MM-dd";
    });
    if (model.birthDay) {
        self.BirthdayLabel.text=[sharedFormatter stringFromDate:model.birthDay];
    }
    
    // 加载图片
    if (model.picture && model.picture.length > 0) {
        [self.picView sd_setImageWithURL:[NSURL URLWithString:model.picture]
                         placeholderImage:[UIImage imageNamed:@"placeholder"]];
    }
}


@end
