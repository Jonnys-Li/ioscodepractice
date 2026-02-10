//
//  MealTypeCell.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "MealTypeCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"

@interface MealTypeCell()

@property (nonatomic, strong) UIView *containerView;

@property (nonatomic, strong) UIView *mealView;
@property (nonatomic, strong) UIView *snackView;
@property (nonatomic, strong) UIImageView *mealImageView;
@property (nonatomic, strong) UIImageView *snackImageView;
@property (nonatomic, strong) UIImageView *mealCheckmark;
@property (nonatomic, strong) UIImageView *snackCheckmark;
@property (nonatomic, strong) UIButton *mealButton;
@property (nonatomic, strong) UIButton *snackButton;

@end

@implementation MealTypeCell

- (instancetype)init {
    self = [super init];
    if (self) {
        self.selectedType = -1;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = CellBackgroundColor();
    
    self.containerView = [[UIView alloc] init];
    self.containerView.backgroundColor = containerColor();
    self.containerView.layer.cornerRadius = 12;
    [self addSubview:self.containerView];

    UILabel *mealTitle = [[UILabel alloc] init];
    mealTitle.text = @"正餐/零食";
    mealTitle.textColor = TextColor();
    mealTitle.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.containerView addSubview:mealTitle];
    
    // 创建选项容器
    UIView *optionsContainer = [[UIView alloc] init];
    [self.containerView addSubview:optionsContainer];
    
    // 创建正餐选项
    self.mealView = [self createOptionViewWithTitle:@"正餐" type:MealTypeOne];
    [optionsContainer addSubview:self.mealView];
    
    // 创建零食选项
    self.snackView = [self createOptionViewWithTitle:@"零食" type:MealTypeTwo];
    [optionsContainer addSubview:self.snackView];
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(0, 12, 0, 16));
    }];
    
    [mealTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(16);
        make.left.equalTo(self.containerView).offset(16);
    }];
    
    [optionsContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(mealTitle.mas_bottom).offset(16);
        make.left.right.equalTo(self.containerView).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        make.bottom.equalTo(self.containerView).offset(-16);
        make.height.equalTo(@120);
    }];
    
    [self.mealView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.equalTo(optionsContainer);
        make.width.equalTo(optionsContainer).multipliedBy(0.5).offset(-7.5);
    }];
    
    [self.snackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.top.bottom.equalTo(optionsContainer);
        make.left.equalTo(self.mealView.mas_right).offset(15);
        make.width.equalTo(self.mealView);
    }];
    
    // 设置初始选中状态
    [self updateSelectionState];
}

- (UIView *)createOptionViewWithTitle:(NSString *)title type:(MealType)type {
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor colorWithRed:0.18 green:0.22 blue:0.26 alpha:1.0];
    view.layer.cornerRadius = 12;
    view.layer.borderWidth = 0;
    view.layer.borderColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0].CGColor;

    UIImageView *imageView = [[UIImageView alloc] init];
    if (type == MealTypeOne) {
        self.mealImageView = imageView;
        imageView.image = [UIImage systemImageNamed:@"fork.knife"];
        imageView.tintColor = [UIColor whiteColor];
    } else {
        self.snackImageView = imageView;
        imageView.image = [UIImage systemImageNamed:@"takeoutbag.and.cup.and.straw"];
        imageView.tintColor = [UIColor whiteColor];
    }
    [view addSubview:imageView];

    UILabel *label = [[UILabel alloc] init];
    label.text = title;
    label.textColor = [UIColor whiteColor];
    label.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    label.textAlignment = NSTextAlignmentCenter;
    [view addSubview:label];

    UIImageView *checkmark = [[UIImageView alloc] init];
    checkmark.image = [UIImage systemImageNamed:@"checkmark.circle.fill"];
    checkmark.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0];
    checkmark.hidden = YES;
    [view addSubview:checkmark];
    
    if (type == MealTypeOne) {
        self.mealCheckmark = checkmark;
    } else {
        self.snackCheckmark = checkmark;
    }

    // 创建按钮用于点击
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button addTarget:self action:@selector(optionTapped:) forControlEvents:UIControlEventTouchUpInside];
    button.tag = type;
    [view addSubview:button];
    
    if (type == MealTypeOne) {
        self.mealButton = button;
    } else {
        self.snackButton = button;
    }

    [imageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(view);
        make.top.equalTo(view).offset(20);
        make.size.mas_equalTo(CGSizeMake(50, 50));
    }];

    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(view);
        make.bottom.equalTo(view).offset(-15);
        make.left.right.equalTo(view).insets(UIEdgeInsetsMake(0, 8, 0, 8));
    }];
    
    [checkmark mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(view).offset(8);
        make.right.equalTo(view).offset(-8);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(view);
    }];

    return view;
}

- (void)optionTapped:(UIButton *)sender {
    MealType type = (MealType)sender.tag;
    // 如果点击的是已选中的项，不处理（不允许取消选中）
    if (self.selectedType == type) {
        return;
    }
    [self setSelectedType:type];
    
    if ([self.delegate respondsToSelector:@selector(mealTypeCell:didSelectType:)]) {
        [self.delegate mealTypeCell:self didSelectType:type];
    }
}

- (void)setSelectedType:(MealType)type {
    _selectedType = type;
    [self updateSelectionState];
}

- (void)updateSelectionState {
    // 更新正餐选项
    BOOL isMealSelected = (self.selectedType == MealTypeOne);
    self.mealView.layer.borderWidth = isMealSelected ? 2.0 : 0;
    self.mealCheckmark.hidden = !isMealSelected;
    
    // 更新零食选项
    BOOL isSnackSelected = (self.selectedType == MealTypeTwo);
    self.snackView.layer.borderWidth = isSnackSelected ? 2.0 : 0;
    self.snackCheckmark.hidden = !isSnackSelected;
    
    // 添加动画效果
    [UIView animateWithDuration:0.2 animations:^{
        self.mealView.alpha = isMealSelected ? 1.0 : 0.8;
        self.snackView.alpha = isSnackSelected ? 1.0 : 0.8;
    }];
}

- (CGFloat)cellHeight {
    return 184.0;
}

@end
