#import "GTVedioCollectionViewCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@interface GTVedioCollectionViewCell()
@property(nonatomic,strong)UILabel *titleLabel;
@property(nonatomic,strong)UIImageView *thumbnailView;
@end

@implementation GTVedioCollectionViewCell

// 关键点 1：重写初始化方法
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    self.contentView.backgroundColor=[UIColor grayColor];
    if (self) {
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews{
    self.thumbnailView = [[UIImageView alloc] init];
    self.thumbnailView.contentMode = UIViewContentModeScaleAspectFill;
    self.thumbnailView.clipsToBounds = YES;
    self.thumbnailView.backgroundColor = [UIColor lightGrayColor]; // 没图时显示灰色
    [self.contentView addSubview:self.thumbnailView];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.numberOfLines = 2;
    self.titleLabel.font = [UIFont systemFontOfSize:14];
    self.titleLabel.textColor = [UIColor blackColor];
    [self.contentView addSubview:self.titleLabel];
    
    [self setupConstraints];
}

-(void)setupConstraints{
    [self.thumbnailView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(150); // 固定图片高度
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.thumbnailView.mas_bottom).offset(5);
        make.left.equalTo(self.contentView).offset(5);
        make.right.equalTo(self.contentView).offset(-5);
    }];
}

-(void)layoutWithModel:(GTVedioItem *)model{
    self.titleLabel.text = model.title;
    // 关键点 2：检查占位图名称拼写 (placeholder)
    [self.thumbnailView sd_setImageWithURL:[NSURL URLWithString:model.cover]
                          placeholderImage:[UIImage imageNamed:@"placeholder"]];
}

@end
