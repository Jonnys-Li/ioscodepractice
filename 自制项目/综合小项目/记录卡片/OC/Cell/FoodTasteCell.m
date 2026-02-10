//
//  FoodTasteCell.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "FoodTasteCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"

@interface FoodTasteCell()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) NSMutableArray<UIView *> *optionViews;
@property (nonatomic, strong) NSMutableArray<UILabel *> *labels;

@end

@implementation FoodTasteCell

- (instancetype)init {
    self = [super init];
    if (self) {
        self.selectedTaste = -1;
        self.optionViews = [NSMutableArray array];
        self.labels = [NSMutableArray array];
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
    titleLabel.text = @"食物的味道";
    titleLabel.textColor = TextColor();
    titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    [self.containerView addSubview:titleLabel];
    
    // 选项容器
    UIView *optionsContainer = [[UIView alloc] init];
    [self.containerView addSubview:optionsContainer];
    
    // 创建选项
    NSArray *options = @[
        @{@"emoji": @"😞", @"title": @"糟糕"},
        @{@"emoji": @"🙂", @"title": @"还可以"},
        @{@"emoji": @"😋", @"title": @"美味"}
    ];
    
    UIView *lastView = nil;
    for (NSInteger i = 0; i < options.count; i++) {
        NSDictionary *option = options[i];
        UIView *optionView = [self createOptionViewWithEmoji:option[@"emoji"]
                                                         title:option[@"title"]
                                                          type:i];
        [optionsContainer addSubview:optionView];
        [self.optionViews addObject:optionView];
        
        [optionView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (lastView) {
                make.left.equalTo(lastView.mas_right).offset(50);
            } else {
                make.left.equalTo(optionsContainer);
            }
            make.centerY.equalTo(optionsContainer);
            make.width.height.equalTo(@80);
            if (i == options.count - 1) {
                make.right.equalTo(optionsContainer);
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
    
    [optionsContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(titleLabel.mas_bottom).offset(16);
        make.left.right.equalTo(self.containerView).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        make.bottom.equalTo(self.containerView).offset(-16);
        make.height.equalTo(@100);
    }];
}

- (UIView *)createOptionViewWithEmoji:(NSString *)emoji title:(NSString *)title type:(FoodTaste)type {
    UIView *view = [[UIView alloc] init];
    view.backgroundColor = [UIColor clearColor];
    
    // Emoji标签
    UILabel *emojiLabel = [[UILabel alloc] init];
    emojiLabel.text = emoji;
    emojiLabel.font = [UIFont systemFontOfSize:40];
    emojiLabel.textAlignment = NSTextAlignmentCenter;
    emojiLabel.layer.cornerRadius = 40;
    emojiLabel.layer.borderWidth = 0;
    emojiLabel.layer.borderColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0].CGColor;
    emojiLabel.clipsToBounds = YES;
    [view addSubview:emojiLabel];
    
    // 文字标签
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = title;
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont systemFontOfSize:14];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [view addSubview:titleLabel];
    [self.labels addObject:titleLabel];
    
    // 按钮
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    [button addTarget:self action:@selector(optionTapped:) forControlEvents:UIControlEventTouchUpInside];
    button.tag = type;
    [view addSubview:button];
    
    [emojiLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(view);
        make.centerX.equalTo(view);
        make.width.height.equalTo(@60);
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(emojiLabel.mas_bottom).offset(8);
        make.centerX.equalTo(view);
        make.left.right.equalTo(view);
        make.bottom.equalTo(view);
    }];
    
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(view);
    }];
    
    return view;
}

- (void)optionTapped:(UIButton *)sender {
    FoodTaste taste = (FoodTaste)sender.tag;
    if (self.selectedTaste == taste) {
        [self setSelectedTaste:-1];
        if ([self.delegate respondsToSelector:@selector(foodTasteCell:didSelectTaste:)]) {
            [self.delegate foodTasteCell:self didSelectTaste:-1];
        }
        return;
    }
    [self setSelectedTaste:taste];
    
    if ([self.delegate respondsToSelector:@selector(foodTasteCell:didSelectTaste:)]) {
        [self.delegate foodTasteCell:self didSelectTaste:taste];
    }
}

- (void)setSelectedTaste:(FoodTaste)taste {
    _selectedTaste = taste;
    [self updateSelectionState];
}

- (void)updateSelectionState {
    for (NSInteger i = 0; i < self.optionViews.count; i++) {
        UIView *view = self.optionViews[i];
        UILabel *emojiLabel = (UILabel *)view.subviews.firstObject;
        BOOL isSelected = (self.selectedTaste == i);
        
        emojiLabel.layer.borderWidth = isSelected ? 2.0 : 0;
        
        [UIView animateWithDuration:0.2 animations:^{
            view.alpha = isSelected ? 1.0 : 0.7;
            emojiLabel.transform = isSelected ? CGAffineTransformMakeScale(1.1, 1.1) : CGAffineTransformIdentity;
        }];
    }
    
    if (self.selectedTaste == -1) {
        for (UIView *view in self.optionViews) {
            UILabel *emojiLabel = (UILabel *)view.subviews.firstObject;
            [UIView animateWithDuration:0.2 animations:^{
                view.alpha = 0.7;
                emojiLabel.transform = CGAffineTransformIdentity;
            }];
        }
    }
}

- (CGFloat)cellHeight {
    // 标题(16) + 上边距(16) + 标题下边距(16) + 选项容器(100) + 下边距(16)
    return 16 + 16 + 16 + 100 + 16;
}

@end

