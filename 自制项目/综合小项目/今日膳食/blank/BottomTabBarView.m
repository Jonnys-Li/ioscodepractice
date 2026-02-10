//
//  BottomTabBarView.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "BottomTabBarView.h"
IB_DESIGNABLE
@interface BottomTabBarView ()

@property (nonatomic, strong) NSArray<UIButton *> *tabButtons;
@property (nonatomic, strong) UIView *indicatorView;

@end

@implementation BottomTabBarView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor whiteColor];
        self.layer.shadowColor = [UIColor blackColor].CGColor;
        self.layer.shadowOffset = CGSizeMake(0, -2);
        self.layer.shadowOpacity = 0.1;
        self.layer.shadowRadius = 4;
        
        self.selectedIndex = 2; // 默认选中 Scanner
        [self setupTabs];
    }
    return self;
}

- (void)setupTabs {
    NSArray *tabs = @[
        @{@"title": @"Daily", @"icon": @"list.bullet"},
        @{@"title": @"Fasting", @"icon": @"bolt.fill"},
        @{@"title": @"Scanner", @"icon": @"fork.knife.circle"},
        @{@"title": @"Explore", @"icon": @"safari.fill"},
        @{@"title": @"Mine", @"icon": @"person.fill"}
    ];
    
    NSMutableArray *buttons = [NSMutableArray array];
    
    // 如果 frame 还没有设置，先创建按钮，布局会在 layoutSubviews 中完成
    for (NSInteger i = 0; i < tabs.count; i++) {
        NSDictionary *tab = tabs[i];
        
        UIButton *tabButton = [UIButton buttonWithType:UIButtonTypeSystem];
        
        // 使用 UIButtonConfiguration（iOS 15.0+）替代已弃用的 imageEdgeInsets 和 titleEdgeInsets
        if (@available(iOS 15.0, *)) {
            UIButtonConfiguration *config = [UIButtonConfiguration plainButtonConfiguration];
            config.image = [UIImage systemImageNamed:tab[@"icon"]];
            config.title = tab[@"title"];
            config.imagePlacement = NSDirectionalRectEdgeTop; // 图片在上方
            config.imagePadding = 4; // 图片和文字之间的间距
            config.titlePadding = 4;
            config.baseForegroundColor = [UIColor grayColor]; // 默认灰色
            tabButton.configuration = config;
        } else {
            // iOS 15.0 以下使用旧 API
            [tabButton setImage:[UIImage systemImageNamed:tab[@"icon"]] forState:UIControlStateNormal];
            [tabButton setTitle:tab[@"title"] forState:UIControlStateNormal];
            
            // 抑制已弃用 API 的警告（仅在 iOS 15.0 以下使用）
            #pragma clang diagnostic push
            #pragma clang diagnostic ignored "-Wdeprecated-declarations"
            tabButton.imageEdgeInsets = UIEdgeInsetsMake(-12, 0, 0, 0);
            tabButton.titleEdgeInsets = UIEdgeInsetsMake(12, -20, -12, 0);
            #pragma clang diagnostic pop
        }
        
        tabButton.titleLabel.font = [UIFont systemFontOfSize:11];
        tabButton.contentVerticalAlignment = UIControlContentVerticalAlignmentCenter;
        tabButton.contentHorizontalAlignment = UIControlContentHorizontalAlignmentCenter;
        
        tabButton.tag = i;
        [tabButton addTarget:self action:@selector(tabButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:tabButton];
        [buttons addObject:tabButton];
        
        // 添加选中指示器（仅对 Scanner）
        if (i == 2) {
            self.indicatorView = [[UIView alloc] init];
            self.indicatorView.backgroundColor = [UIColor blackColor];
            self.indicatorView.tag = 999;
            [self addSubview:self.indicatorView];
        }
    }
    
    self.tabButtons = buttons;
    [self updateTabStates];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    if (self.bounds.size.width == 0 || self.bounds.size.height == 0) {
        return; // 如果 frame 无效，不进行布局
    }
    
    if (self.tabButtons.count == 0) {
        return; // 如果按钮还没有创建，不进行布局
    }
    
    CGFloat tabWidth = self.bounds.size.width / self.tabButtons.count;
    CGFloat tabHeight = self.bounds.size.height;
    
    for (NSInteger i = 0; i < self.tabButtons.count; i++) {
        UIButton *button = self.tabButtons[i];
        button.frame = CGRectMake(i * tabWidth, 0, tabWidth, tabHeight);
    }
    
    if (self.indicatorView) {
        self.indicatorView.frame = CGRectMake(2 * tabWidth + tabWidth/2 - 15, tabHeight - 2, 30, 2);
    }
}

- (void)tabButtonTapped:(UIButton *)sender {
    self.selectedIndex = sender.tag;
    [self updateTabStates];
    
    if ([self.delegate respondsToSelector:@selector(bottomTabBarDidSelectIndex:)]) {
        [self.delegate bottomTabBarDidSelectIndex:sender.tag];
    }
}

- (void)setSelectedIndex:(NSInteger)selectedIndex animated:(BOOL)animated {
    _selectedIndex = selectedIndex;
    [self updateTabStates];
}

- (void)updateTabStates {
    for (NSInteger i = 0; i < self.tabButtons.count; i++) {
        UIButton *button = self.tabButtons[i];
        if (i == self.selectedIndex) {
            if (@available(iOS 15.0, *)) {
                // 使用 UIButtonConfiguration 更新状态
                UIButtonConfiguration *config = button.configuration;
                if (config) {
                    config.baseForegroundColor = [UIColor blackColor];
                    button.configuration = config;
                }
            } else {
                button.tintColor = [UIColor blackColor];
            }
            button.titleLabel.font = [UIFont boldSystemFontOfSize:11];
        } else {
            if (@available(iOS 15.0, *)) {
                // 使用 UIButtonConfiguration 更新状态
                UIButtonConfiguration *config = button.configuration;
                if (config) {
                    config.baseForegroundColor = [UIColor grayColor];
                    button.configuration = config;
                }
            } else {
                button.tintColor = [UIColor grayColor];
            }
            button.titleLabel.font = [UIFont systemFontOfSize:11];
        }
    }
}

@end

