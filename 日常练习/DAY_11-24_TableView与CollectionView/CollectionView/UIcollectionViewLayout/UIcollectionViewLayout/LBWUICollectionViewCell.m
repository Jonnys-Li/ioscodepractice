#import "LBWUICollectionViewCell.h"

@interface LBWUICollectionViewCell ()
@property(nonatomic, strong) UIImageView *imgView;
@end

@implementation LBWUICollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    // 初始化 imgView
    self.imgView = [[UIImageView alloc] init];
    self.imgView.contentMode = UIViewContentModeScaleAspectFill;
    self.imgView.clipsToBounds = YES;
    [self.contentView addSubview:self.imgView];
}

// 关键点：当 Cell 大小改变时，自动调整图片大小
- (void)layoutSubviews {
    [super layoutSubviews];
    self.imgView.frame = self.contentView.bounds;
}

// 更新图片方法
- (void)updateCellWithImageName:(NSString *)imageName {
    self.imgView.image = [UIImage imageNamed:imageName];
}

@end
