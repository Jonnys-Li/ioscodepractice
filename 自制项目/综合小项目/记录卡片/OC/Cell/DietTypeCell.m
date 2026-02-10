//
//  DietTypeCell.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "DietTypeCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"

@interface DietTypeCell()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) NSMutableArray<UIView *> *optionViews;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *checkmarks;

@end

@implementation DietTypeCell

- (instancetype)init {
    self = [super init];
    if (self) {
        self.selectedType = -1;
        self.optionViews = [NSMutableArray array];
        self.checkmarks = [NSMutableArray array];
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
    
    // 标题
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"饮食类型";
    titleLabel.textColor = TextColor();
    titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.containerView addSubview:titleLabel];
    
    // 问号图标
    UIButton *infoButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [infoButton setImage:[UIImage systemImageNamed:@"questionmark.circle"] forState:UIControlStateNormal];
    infoButton.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0];
    [self.containerView addSubview:infoButton];
    
    // 选项容器
    UIView *optionsContainer = [[UIView alloc] init];
    [self.containerView addSubview:optionsContainer];
    
    // 创建选项
    NSArray *options = @[
        @{@"title": @"生酮饮食", @"desc": @"高脂肪,适量蛋白质,极少的碳水化合物", @"icon": @"🥑"},
        @{@"title": @"低碳饮食", @"desc": @"大量的蛋白质和脂肪,低碳水化合物", @"icon": @"🥩"},
        @{@"title": @"混合式饮食", @"desc": @"碳水化合物,蛋白质和脂肪均衡搭配", @"icon": @"🍲"},
        @{@"title": @"高碳饮食", @"desc": @"大量的碳水化合物,适量蛋白质,少量脂肪", @"icon": @"🍕"},
        @{@"title": @"我不确定", @"desc": @"", @"icon": @"🍽️"}
    ];
    
    UIView *lastView = nil;
    for (NSInteger i = 0; i < options.count; i++) {
        NSDictionary *option = options[i];
        UIView *optionView = [self createOptionViewWithTitle:option[@"title"]
                                                   description:option[@"desc"]
                                                      iconName:option[@"icon"]
                                                          type:i];
        [optionsContainer addSubview:optionView];
        [self.optionViews addObject:optionView];
        
        [optionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(optionsContainer);
            if (lastView) {
                make.top.equalTo(lastView.mas_bottom).offset(12);
            } else {
                make.top.equalTo(optionsContainer);
            }
            if (i == options.count - 1) {
                make.bottom.equalTo(optionsContainer);
            }
        }];
        
        lastView = optionView;
    }
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(0, 12, 0, 16));
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(16);
        make.left.equalTo(self.containerView).offset(16);
    }];
    
    [infoButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLabel);
        make.left.equalTo(titleLabel.mas_right).offset(8);
        make.size.mas_equalTo(CGSizeMake(20, 20));
    }];
    
    [optionsContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLabel.mas_bottom).offset(16);
        make.left.right.equalTo(self.containerView).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        make.bottom.equalTo(self.containerView).offset(-16);
    }];
}

- (UIView *)createOptionViewWithTitle:(NSString *)title description:(NSString *)desc iconName:(NSString *)iconName type:(DietType)type {
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor colorWithRed:0.18 green:0.22 blue:0.26 alpha:1.0];
    view.layer.cornerRadius = 12;
    view.layer.borderWidth = 0;
    view.layer.borderColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0].CGColor;
    
    // 图标（使用UILabel显示emoji）
    UILabel *iconLabel = [[UILabel alloc] init];
    NSArray *iconEmojis = @[@"🥑", @"🥩", @"🍲", @"🍕", @"🍽️"];
    if (type < iconEmojis.count) {
        iconLabel.text = iconEmojis[type];
    } else {
        iconLabel.text = @"❓";
    }
    iconLabel.font = [UIFont systemFontOfSize:32];
    iconLabel.textAlignment = NSTextAlignmentCenter;
    [view addSubview:iconLabel];
    
    // 标题
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = title;
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
    [view addSubview:titleLabel];
    
    // 描述
    UILabel *descLabel = [[UILabel alloc] init];
    descLabel.text = desc;
    descLabel.textColor = [UIColor colorWithWhite:1.0 alpha:0.7];
    descLabel.font = [UIFont systemFontOfSize:13];
    descLabel.numberOfLines = 0;
    [view addSubview:descLabel];
    
    // 勾选图标
    UIImageView *checkmark = [[UIImageView alloc] init];
    checkmark.image = [UIImage systemImageNamed:@"checkmark.circle.fill"];
    checkmark.tintColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0];
    checkmark.hidden = YES;
    [view addSubview:checkmark];
    [self.checkmarks addObject:checkmark];
    
    // 按钮
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button addTarget:self action:@selector(optionTapped:) forControlEvents:UIControlEventTouchUpInside];
    button.tag = type;
    [view addSubview:button];
    
    [iconLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(view).offset(16);
        make.centerY.equalTo(view);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(iconLabel.mas_right).offset(12);
        make.top.equalTo(view).offset(16);
        make.right.equalTo(checkmark.mas_left).offset(-8);
    }];
    
    if (desc.length > 0) {
        [descLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(titleLabel);
            make.top.equalTo(titleLabel.mas_bottom).offset(6);
            make.right.equalTo(titleLabel);
            make.bottom.equalTo(view).offset(-16);
        }];
    } else {
        [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(view).offset(-16);
        }];
    }
    
    [checkmark mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(view).offset(12);
        make.right.equalTo(view).offset(-12);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(view);
    }];
    
    return view;
}

- (void)optionTapped:(UIButton *)sender {
    DietType type = (DietType)sender.tag;
    // 如果点击的是已选中的项，取消选中（允许取消选中）
    if (self.selectedType == type) {
        [self setSelectedType:-1];
        if ([self.delegate respondsToSelector:@selector(dietTypeCell:didSelectType:)]) {
            [self.delegate dietTypeCell:self didSelectType:-1];
        }
        return;
    }
    [self setSelectedType:type];
    
    if ([self.delegate respondsToSelector:@selector(dietTypeCell:didSelectType:)]) {
        [self.delegate dietTypeCell:self didSelectType:type];
    }
}

- (void)setSelectedType:(DietType)type {
    _selectedType = type;
    [self updateSelectionState];
}

- (void)updateSelectionState {
    for (NSInteger i = 0; i < self.optionViews.count; i++) {
        UIView *view = self.optionViews[i];
        UIImageView *checkmark = self.checkmarks[i];
        BOOL isSelected = (self.selectedType == i);
        
        view.layer.borderWidth = isSelected ? 2.0 : 0;
        checkmark.hidden = !isSelected;
        
        [UIView animateWithDuration:0.2 animations:^{
            view.alpha = isSelected ? 1.0 : 0.8;
        }];
    }
    
    if (self.selectedType == -1) {
        for (UIView *view in self.optionViews) {
            [UIView animateWithDuration:0.2 animations:^{
                view.alpha = 0.8;
            }];
        }
    }
}

- (CGFloat)cellHeight {
    // 标题(16) + 上边距(16) + 标题下边距(16) + 5个选项(每个约70) + 选项间距(12*4) + 下边距(16)
    return 16 + 16 + 16 + 5 * 70 + 12 * 4 + 16;
}

@end
