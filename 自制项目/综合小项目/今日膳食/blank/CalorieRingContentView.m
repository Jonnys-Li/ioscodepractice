#import "CalorieRingContentView.h"
#import <Masonry/Masonry.h>
IB_DESIGNABLE
@interface CalorieRingContentView ()

@property (nonatomic, strong, readwrite) UILabel *caloriesLabel;
@property (nonatomic, strong, readwrite) UILabel *kcalLeftLabel;
@property (nonatomic, strong) UIImageView *syncIcon;
@property (nonatomic, strong) UIImageView *pencilIcon;

// 核心：容器视图
@property (nonatomic, strong) UIView *containerView;

@end

@implementation CalorieRingContentView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    
    // 1. 初始化容器视图
    self.containerView = [[UIView alloc] init];
    [self addSubview:self.containerView];
    
    // 2. 初始化子控件并添加到 containerView
    self.syncIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"arrow.left.arrow.right"]];
    self.syncIcon.tintColor = [UIColor lightGrayColor];
    self.syncIcon.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:self.syncIcon];
    
    self.caloriesLabel = [[UILabel alloc] init];
    self.caloriesLabel.font = [UIFont systemFontOfSize:48 weight:UIFontWeightBold];
    self.caloriesLabel.textAlignment = NSTextAlignmentCenter;
    self.caloriesLabel.text = @"1720";
    [self.containerView addSubview:self.caloriesLabel];
    
    self.kcalLeftLabel = [[UILabel alloc] init];
    self.kcalLeftLabel.font = [UIFont systemFontOfSize:16];
    self.kcalLeftLabel.textColor = [UIColor grayColor];
    self.kcalLeftLabel.text = @"kcal left";
    [self.containerView addSubview:self.kcalLeftLabel];
    
    self.pencilIcon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"pencil"]];
    self.pencilIcon.tintColor = [UIColor lightGrayColor];
    self.pencilIcon.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:self.pencilIcon];
    
    [self setupConstraints];
}

- (void)setupConstraints {
    // A. 容器视图约束：在父视图中完全居中
    // ========== Masonry 方式 ==========
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.centerY.equalTo(self);
        // 容器的宽高由子控件撑开，不需要写死
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    [NSLayoutConstraint activateConstraints:@[
        [self.containerView.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
        [self.containerView.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
        // 容器的宽高由子控件撑开，不需要写死
    ]];
    */
    
    // B. 内部控件约束（垂直链条）
    // 1. 同步图标（顶部）
    // ========== Masonry 方式 ==========
    [self.syncIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView);
        make.centerX.equalTo(self.containerView);
        make.width.height.equalTo(@20);
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    [self.syncIcon.topAnchor constraintEqualToAnchor:self.containerView.topAnchor],
    [self.syncIcon.centerXAnchor constraintEqualToAnchor:self.containerView.centerXAnchor],
    [self.syncIcon.widthAnchor constraintEqualToConstant:20],
    [self.syncIcon.heightAnchor constraintEqualToConstant:20],
    */
    
    // 2. 卡路里数字（中间）
    // ========== Masonry 方式 ==========
    [self.caloriesLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.syncIcon.mas_bottom).offset(8);
        make.centerX.equalTo(self.containerView);
        make.leading.greaterThanOrEqualTo(self.containerView);
        make.trailing.lessThanOrEqualTo(self.containerView);
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    [self.caloriesLabel.topAnchor constraintEqualToAnchor:self.syncIcon.bottomAnchor constant:8],
    [self.caloriesLabel.centerXAnchor constraintEqualToAnchor:self.containerView.centerXAnchor],
    [self.caloriesLabel.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.containerView.leadingAnchor],
    [self.caloriesLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.containerView.trailingAnchor],
    */
    
    // 3. kcal left 标签（底部区域）
    // ========== Masonry 方式 ==========
    [self.kcalLeftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.caloriesLabel.mas_bottom).offset(8);
        make.centerX.equalTo(self.containerView).offset(-10); // 偏移预留铅笔位
        make.bottom.equalTo(self.containerView); // 撑起容器底部
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    [self.kcalLeftLabel.topAnchor constraintEqualToAnchor:self.caloriesLabel.bottomAnchor constant:8],
    [self.kcalLeftLabel.centerXAnchor constraintEqualToAnchor:self.containerView.centerXAnchor constant:-10], // 偏移预留铅笔位
    [self.kcalLeftLabel.bottomAnchor constraintEqualToAnchor:self.containerView.bottomAnchor], // 撑起容器底部
    */
    
    // 4. 铅笔图标（kcal left 的右侧）
    // ========== Masonry 方式 ==========
    [self.pencilIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.equalTo(self.kcalLeftLabel.mas_trailing).offset(5);
        make.centerY.equalTo(self.kcalLeftLabel);
        make.width.height.equalTo(@14);
        make.trailing.lessThanOrEqualTo(self.containerView);
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    [self.pencilIcon.leadingAnchor constraintEqualToAnchor:self.kcalLeftLabel.trailingAnchor constant:5],
    [self.pencilIcon.centerYAnchor constraintEqualToAnchor:self.kcalLeftLabel.centerYAnchor],
    [self.pencilIcon.widthAnchor constraintEqualToConstant:14],
    [self.pencilIcon.heightAnchor constraintEqualToConstant:14],
    [self.pencilIcon.trailingAnchor constraintLessThanOrEqualToAnchor:self.containerView.trailingAnchor]
    */
}

- (void)updateCalories:(NSInteger)calories {
    self.caloriesLabel.text = [NSString stringWithFormat:@"%ld", (long)calories];
}

@end

