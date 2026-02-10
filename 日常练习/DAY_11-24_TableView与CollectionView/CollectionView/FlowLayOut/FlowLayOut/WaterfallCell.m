//
//  WaterfallCell.m
//  FlowLayOut
//
//  Created by zjs on 2026/1/30.
//

#import "WaterfallCell.h"

@implementation WaterfallCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self setupSubviews];
    }
    return self;
}

- (void)setupSubviews {
    self.backgroundColor = [UIColor whiteColor];
    self.layer.cornerRadius = 8;
    self.layer.masksToBounds = YES;
    
    // 颜色视图
    _colorView = [[UIView alloc] init];
    _colorView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:_colorView];
    
    // 标题标签
    _titleLabel = [[UILabel alloc] init];
    _titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    _titleLabel.font = [UIFont systemFontOfSize:16];
    _titleLabel.textAlignment = NSTextAlignmentCenter;
    _titleLabel.numberOfLines = 0;
    [self.contentView addSubview:_titleLabel];
    
    // 使用 Auto Layout
    [NSLayoutConstraint activateConstraints:@[
        // 颜色视图约束
        [_colorView.topAnchor constraintEqualToAnchor:self.contentView.topAnchor],
        [_colorView.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor],
        [_colorView.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor],
        [_colorView.heightAnchor constraintEqualToConstant:100],
        
        // 标题标签约束
        [_titleLabel.topAnchor constraintEqualToAnchor:_colorView.bottomAnchor constant:10],
        [_titleLabel.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:10],
        [_titleLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-10],
        [_titleLabel.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-10]
    ]];
}

- (void)configureWithTitle:(NSString *)title color:(UIColor *)color {
    self.titleLabel.text = title;
    self.colorView.backgroundColor = color;
}

@end
