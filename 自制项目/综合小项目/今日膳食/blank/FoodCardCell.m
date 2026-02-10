
#import "FoodCardCell.h"
#import <Masonry/Masonry.h>

@interface FoodCardCell ()

@end

@implementation FoodCardCell

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
//    self.selectionStyle = UITableViewCellSelectionStyleNone;
    self.backgroundColor = [UIColor clearColor];
    self.contentView.backgroundColor = [UIColor clearColor];
   self.layer.shadowColor = [UIColor blackColor].CGColor;
   self.layer.shadowOffset = CGSizeMake(0, 2);
   self.layer.shadowRadius = 4;
   self.layer.shadowOpacity = 0.1;
   self.layer.masksToBounds = NO;
    // 2. 白色卡片容器
    self.cardContainerView = [[UIView alloc] init];
    self.cardContainerView.backgroundColor = [UIColor greenColor];
    self.cardContainerView.layer.cornerRadius = 16;
    // 阴影设置
    self.cardContainerView.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cardContainerView.layer.shadowOffset = CGSizeMake(0, 4);
    self.cardContainerView.layer.shadowRadius = 8;
    self.cardContainerView.layer.shadowOpacity = 0.05;
    [self.contentView addSubview:self.cardContainerView];

    // 3. 卡片内部组件
    self.foodImageView = [[UIImageView alloc] init];
    self.foodImageView.layer.cornerRadius = 12;
    self.foodImageView.clipsToBounds = YES;
    self.foodImageView.backgroundColor = [UIColor colorWithWhite:0.95 alpha:1.0];
    [self.cardContainerView addSubview:self.foodImageView];
   // 2. 进度覆盖层（半透明黑色 + 百分比文字）
   self.progressOverlay = [[UIView alloc] init];
   self.progressOverlay.backgroundColor = [UIColor colorWithWhite:0 alpha:0.5];
   self.progressOverlay.layer.cornerRadius = 10;
   self.progressOverlay.hidden = YES; // 默认隐藏
   [self.foodImageView addSubview:self.progressOverlay];
   
   self.progressLabel = [[UILabel alloc] init];
   self.progressLabel.text = @"0%";
   self.progressLabel.textColor = [UIColor whiteColor];
   self.progressLabel.font = [UIFont boldSystemFontOfSize:16];
   self.progressLabel.textAlignment = NSTextAlignmentCenter;
   [self.progressOverlay addSubview:self.progressLabel];
      // 3. 下侧文字容器（包含标题和图标）
   UIView *bottomContainer = [[UIView alloc] init];
   [self.cardContainerView addSubview:bottomContainer];
   // 标题文字
   self.titleLabel = [[UILabel alloc] init];
   self.titleLabel.text = @"Scanning food details...";
   self.titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
    self.titleLabel.textColor = [UIColor blackColor]; // 确保可见
   self.titleLabel.numberOfLines = 2;
   [self.cardContainerView addSubview:self.titleLabel];
    //详细标签
    UILabel *detailLabel=[[UILabel alloc]init];
    detailLabel.tag=99;
    detailLabel.font=[UIFont systemFontOfSize:12];
    detailLabel.textColor=[UIColor grayColor];
    detailLabel.text=@"30 min * 520kcal";
    [self.cardContainerView addSubview:detailLabel];

    // --- 约束布局 ---
    // 卡片容器布局 - 占满整个 cell，无偏移
    [self.cardContainerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.leading.trailing.bottom.equalTo(self.contentView);
    }];

    // 图片布局（顶部，占满宽度，高度按比例）
    [self.foodImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.trailing.top.equalTo(self.cardContainerView);
        make.height.equalTo(self.foodImageView.mas_width).multipliedBy(0.75); // 4:3 比例
    }];

    // 进度覆盖层约束（覆盖整个图片）
    [self.progressOverlay mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.leading.trailing.bottom.equalTo(self.foodImageView);
    }];

    // 进度文字居中
    [self.progressLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.centerY.equalTo(self.progressOverlay);
    }];

    // 文字容器布局（在图片下方）
    [bottomContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.equalTo(self.cardContainerView).offset(12);
        make.trailing.equalTo(self.cardContainerView).offset(-12);
        make.top.equalTo(self.foodImageView.mas_bottom).offset(12);
        make.bottom.equalTo(self.cardContainerView).offset(-12);
    }];

    // 标题约束
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.trailing.equalTo(bottomContainer);
        make.top.equalTo(bottomContainer);
        make.height.greaterThanOrEqualTo(@20);
    }];

    // 详情标签约束（时间和卡路里）
    // 详情标签约束（使用局部变量 detailLabel）
    [detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.trailing.equalTo(bottomContainer);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(8);
        make.bottom.equalTo(bottomContainer);
    }];

   
}
// 6 个参数
- (void)configureWithImage:(UIImage *)image
                    title:(NSString *)title
                 progress:(CGFloat)progress
                      time:(NSString *)time
                 isFirstRow:(BOOL)isFirstRow
                 isLastRow:(BOOL)isLastRow {
    // 配置图片、标题、进度
    if (image) {
        self.foodImageView.image = image;
    }
    if (title && title.length > 0) {
        self.titleLabel.text = title;
    }
    // 配置简介（下方）- 通过 tag 查找 detailLabel
    UILabel *detailLabel = [self.cardContainerView viewWithTag:999];
    if (detailLabel && [detailLabel isKindOfClass:[UILabel class]]) {
        // 格式化简介信息：时间 + 卡路里
        if (time && time.length > 0) {
            // 假设你有一个卡路里参数，或者可以从其他地方获取
            // 这里先用时间，你可以后续添加卡路里信息
            detailLabel.text = [NSString stringWithFormat:@"%@ • 520 kcal", time];
        } else {
            detailLabel.text = @"30 min • 520 kcal"; // 默认值
        }
    }
    // 更新进度显示
    if (progress > 0 && progress < 1.0) {
        self.progressOverlay.hidden = NO;
        self.progressOverlay.alpha = 1.0;
        self.progressLabel.text = [NSString stringWithFormat:@"%.0f%%", progress * 100];
    } else if (progress >= 1.0) {
        self.progressOverlay.hidden = NO;
        self.progressOverlay.alpha = 1.0;
        self.progressLabel.text = @"100%";
    } else {
        self.progressOverlay.hidden = YES;
        self.progressOverlay.alpha = 0.0;
    }
    // 配置时间（如果提供了）
    if (time && time.length > 0) {
        self.timeLabel.text = time;
        self.timeLabel.hidden = NO;
    } else {
        self.timeLabel.hidden = YES;
    }
}
    @end

