//
//  LBWTabBar.m
//  BuDeJie
//
//  Created by zjs on 2026/2/4.
//

#import "LBWTabBar.h"
#import "LBWTabBarButton.h"
#import <Masonry/Masonry.h>



#pragma mark - LBWTabBar

@interface LBWTabBar ()

@property (nonatomic, strong) NSMutableArray<LBWTabBarButton *> *buttons;
@property (nonatomic, assign) NSInteger selectedIndex;

@end

@implementation LBWTabBar

#pragma mark - Initialization

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor whiteColor];
    self.opaque = YES;
    self.clearsContextBeforeDrawing = NO;
    
    self.buttons = [NSMutableArray array];
    self.selectedIndex = 0;
    
    [self setupSeparatorLine];
}

- (void)setupSeparatorLine {
    UIView *separatorLine = [[UIView alloc] init];
    separatorLine.backgroundColor = [UIColor colorWithRed:0.9 green:0.9 blue:0.9 alpha:1.0];
    [self addSubview:separatorLine];
    [separatorLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.leading.trailing.equalTo(self);
        make.height.mas_equalTo(0.5);
    }];
}

#pragma mark - Public Methods

- (void)addTabBarButtonWithTitle:(NSString *)title 
                           image:(UIImage *)image 
                   selectedImage:(UIImage *)selectedImage 
                      isPublish:(BOOL)isPublish {
    LBWTabBarButton *button = [self createButtonWithTitle:title 
                                                    image:image 
                                            selectedImage:selectedImage 
                                               isPublish:isPublish];
    [self addSubview:button];
    [self.buttons addObject:button];
}

- (void)setSelectedIndex:(NSInteger)index {
    if (index < 0 || index >= self.buttons.count) {
        return;
    }
    
    for (NSInteger i = 0; i < self.buttons.count; i++) {
        LBWTabBarButton *button = self.buttons[i];
        if (!button.isPublishButton) {
            button.selected = (i == index);
        }
    }
    
    _selectedIndex = index;
}

#pragma mark - Private Methods

- (LBWTabBarButton *)createButtonWithTitle:(NSString *)title 
                                      image:(UIImage *)image 
                              selectedImage:(UIImage *)selectedImage 
                                 isPublish:(BOOL)isPublish {
    LBWTabBarButton *button = [LBWTabBarButton buttonWithType:UIButtonTypeCustom];
    button.normalImage = image;
    button.selectedImage = selectedImage;
    button.isPublishButton = isPublish;
    
    // 设置图片
    UIImage *normalImg = [image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    UIImage *selectedImg = [selectedImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    [button setImage:normalImg forState:UIControlStateNormal];
    [button setImage:selectedImg forState:UIControlStateSelected];
    
    // 设置文字
    if (title) {
        [button setTitle:title forState:UIControlStateNormal];
        [button setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
        [button setTitleColor:[UIColor blackColor] forState:UIControlStateSelected];
        button.titleLabel.font = [UIFont systemFontOfSize:16.0];
        button.titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    
    // 设置按钮属性
    button.contentVerticalAlignment = UIControlContentVerticalAlignmentCenter;
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentCenter;
    button.imageView.contentMode = UIViewContentModeScaleAspectFit;
    
    [button addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    
    return button;
}

- (void)buttonClick:(LBWTabBarButton *)button {
    NSInteger index = [self.buttons indexOfObject:button];
    
    if (button.isPublishButton) {
        [self handlePublishButtonClick];
    } else {
        [self handleNormalButtonClick:index];
    }
}

- (void)handlePublishButtonClick {
    if (self.publishButtonClickBlock) {
        self.publishButtonClickBlock();
    }
    if ([self.delegate respondsToSelector:@selector(tabBarDidClickPublishButton:)]) {
        [self.delegate tabBarDidClickPublishButton:self];
    }
}

- (void)handleNormalButtonClick:(NSInteger)index {
    [self setSelectedIndex:index];
    if ([self.delegate respondsToSelector:@selector(tabBar:didSelectIndex:)]) {
        [self.delegate tabBar:self didSelectIndex:index];
    }
}

#pragma mark - Layout

- (void)layoutSubviews {
    [super layoutSubviews];
    
    [self ensureAppearance];
    [self layoutButtons];
}

- (void)ensureAppearance {
    // 确保背景色和透明度不被修改
    if (self.backgroundColor != [UIColor whiteColor]) {
        self.backgroundColor = [UIColor whiteColor];
    }
    if (self.alpha != 1.0 && !self.hidden) {
        self.alpha = 1.0;
    }
}

- (void)layoutButtons {
    CGFloat tabBarBaseHeight = 49.0;
    CGFloat safeAreaBottom = 0;
    if (@available(iOS 11.0, *)) {
        safeAreaBottom = self.safeAreaInsets.bottom;
    }
    
    CGFloat btnW = self.bounds.size.width / self.buttons.count;
    CGFloat btnH = tabBarBaseHeight;
    
    for (NSInteger i = 0; i < self.buttons.count; i++) {
        LBWTabBarButton *button = self.buttons[i];
        CGFloat x = i * btnW;
        button.frame = CGRectMake(x, 0, btnW, btnH);
    }
}

@end
