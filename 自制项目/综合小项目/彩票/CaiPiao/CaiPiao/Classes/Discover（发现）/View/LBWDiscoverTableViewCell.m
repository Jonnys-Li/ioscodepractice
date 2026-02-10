#import "LBWDiscoverTableViewCell.h"
#import <Masonry/Masonry.h>

@interface LBWDiscoverTableViewCell ()
@property(nonatomic, strong) UILabel *fontLabel; // 属性建议小写开头
@property(nonatomic,strong)UILabel *detaillb;
@property(nonatomic,strong)UIImageView *imgView;
@end


@implementation LBWDiscoverTableViewCell


// 1. 在初始化方法里【只创建一次】控件
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:@"cellID"];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    // 创建控件
    self.fontLabel = [[UILabel alloc] init];
    self.fontLabel.text = @"合买";
    self.fontLabel.font = [UIFont systemFontOfSize:50];
    
    // 注意：设置文字颜色用 textColor
    self.fontLabel.textColor = [UIColor orangeColor];
    
    [self.contentView addSubview:self.fontLabel];
    
    // 2. 立即设置约束
    CGFloat space = 10.0;
    [self.fontLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView.mas_top).offset(space);
        make.left.equalTo(self.contentView.mas_left).offset(space);
//        // 建议加上底部约束，这样 cell 才能根据内容自适应高度
//        make.bottom.equalTo(self.contentView.mas_bottom).offset(-space);
    }];
    
    
    //设置detailLabel
    self.detaillb=[[UILabel alloc]init];
    self.detaillb.text=@"跟着高手买，奖金一起坑！";
    self.detaillb.textColor=[UIColor redColor];
    self.detaillb.font=[UIFont systemFontOfSize:25];
    [self.contentView addSubview:self.detaillb];
    
    [self.detaillb mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.fontLabel.mas_bottom).offset(space);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-space);
        make.left.equalTo(self.contentView.mas_left).offset(space);
    }];
    
    
    //设置彩票图片
    self.imgView=[[UIImageView alloc]init];
    self.imgView.image=[UIImage systemImageNamed:@"house.fill"];
    self.imgView.contentMode= UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.imgView];
    
    [self.imgView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        // 1. 固定宽高，这样图片就不会变形，也不会显得太挤
            make.width.height.mas_equalTo(60);
            // 2. 垂直居中，而不是用 top/bottom 撑满
            make.centerY.equalTo(self.contentView.mas_centerY);
            // 3. 距离右边框留出足够的间距（注意是负数）
            make.right.equalTo(self.contentView.mas_right).offset(-15);
            // 4. 左边依然约束到文字，保持间距
            make.left.equalTo(self.detaillb.mas_right).offset(10);
    }];
    
}

// layoutSubviews 保持默认或只做纯坐标微调，不要在这里 addView
- (void)layoutSubviews {
    [super layoutSubviews];
}

@end
