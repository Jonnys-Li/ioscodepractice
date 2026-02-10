//
//  ViewController.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "ViewController.h"
#import "DailyLogModel.h"
#import "CalorieRingView.h"
#import "CalorieRingContentView.h"
#import "MacrosView.h"
#import "MealTypeSelectorView.h"
#import "RecentlyLoggedView.h"
#import "BottomTabBarView.h"
#import "FoodInputManager.h"
#import "FoodItem.h"
#import "FoodImagesTableView.h"
#import "DailyViewController.h"
#import"FastingViewController.h"
#import <Masonry/Masonry.h>


@interface ViewController () <MealTypeSelectorViewDelegate, RecentlyLoggedViewDelegate, BottomTabBarViewDelegate, FoodInputManagerDelegate>

@property (weak, nonatomic) IBOutlet UIButton *previousDayButton;
@property (weak, nonatomic) IBOutlet UILabel *dateLabel;
@property (weak, nonatomic) IBOutlet CalorieRingView *ringView;
@property (weak, nonatomic) IBOutlet UIButton *nextDayButton;
@property (weak, nonatomic) IBOutlet UIButton *fabButton;

@property (nonatomic, strong) NSDate *currentDate;
@property (nonatomic, strong) DailyLogModel *dailyLog;

// 封装的视图组件
@property (nonatomic, strong) CalorieRingContentView *ringContentView;
@property (nonatomic, strong) MacrosView *macrosView;
@property (nonatomic, strong) MealTypeSelectorView *mealTypeSelector;
@property (nonatomic, strong) RecentlyLoggedView *recentlyLoggedView;
@property (nonatomic, strong) BottomTabBarView *bottomTabBar;
@property (nonatomic, strong) FoodImagesTableView *foodImagesTableView;

// 滚动容器
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;

// 管理器
@property (nonatomic, strong) FoodInputManager *foodInputManager;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 初始化
    self.currentDate = [NSDate date];
    self.dateLabel.font = [UIFont systemFontOfSize:24];
    
    // 初始化管理器
    self.foodInputManager = [[FoodInputManager alloc] init];
    self.foodInputManager.delegate = self;
    
    // 设置圆环内容视图
    [self setupRingContentView];
    
    // 设置 FAB 按钮
    [self setupFABButton];
    
    // 创建封装的视图组件
    [self setupViews];
    
    // 设置 Auto Layout 约束（需要在所有视图创建后）
    [self setupConstraints];
    
    // 加载数据
    [self loadDataForDate:self.currentDate];
}
-(void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self.navigationController setNavigationBarHidden:YES animated:animated];
    
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    // Auto Layout 会自动处理布局，不再需要手动设置 frame
    
    // 确保 fabButton 始终显示在最上层
    if (self.fabButton) {
        [self.view bringSubviewToFront:self.fabButton];
    }
    
    // 在布局完成后刷新foodImagesTableView
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (self.foodImagesTableView) {
            [self.foodImagesTableView reloadData];
        }
    });
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
    // 确保foodImagesTableView数据已加载
    if (self.foodImagesTableView) {
        [self.foodImagesTableView reloadData];
    }
}
#pragma mark - Setup Methods

- (void)setupRingContentView {
    self.ringContentView = [[CalorieRingContentView alloc] init];
    
    if (self.ringView && self.ringContentView) {
        [self.ringView addSubview:self.ringContentView];
        self.ringView.backgroundColor = [UIColor clearColor];
    }
}

- (void)setupFABButton {
    self.fabButton.layer.cornerRadius = 28;
    self.fabButton.clipsToBounds = YES;
    self.fabButton.backgroundColor = [UIColor blackColor];
    [self.fabButton setTintColor:[UIColor whiteColor]];
}

- (void)setupViews {
    // 创建滚动视图容器
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.showsVerticalScrollIndicator = YES;
    [self.view addSubview:self.scrollView];
    
    // 创建内容视图（放在ScrollView中）
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    
    // 将ringView从view移动到contentView（如果ringView存在）
    if (self.ringView && self.contentView) {
        [self.ringView removeFromSuperview];
        [self.contentView addSubview:self.ringView];
    }
    
    // 宏量营养素视图（添加到contentView中）
    self.macrosView = [[MacrosView alloc] init];
    if (self.macrosView) {
        [self.contentView addSubview:self.macrosView];
    }
    
    // 餐点类型选择器（添加到contentView中）
    self.mealTypeSelector = [[MealTypeSelectorView alloc] init];
    if (self.mealTypeSelector) {
        self.mealTypeSelector.delegate = self;
        self.mealTypeSelector.selectedIndex = 1; // 默认 Breakfast
        [self.contentView addSubview:self.mealTypeSelector];
    }
    
    // 食物图片列表视图（添加到contentView中）
    self.foodImagesTableView = [[FoodImagesTableView alloc] init];
    if (self.foodImagesTableView) {
        self.foodImagesTableView.currentMealTypeIndex = 1; // 默认选择 Breakfast
        [self.contentView addSubview:self.foodImagesTableView];
    }
    
    // 最近记录视图
    self.recentlyLoggedView = [[RecentlyLoggedView alloc] init];
    if (self.recentlyLoggedView) {
        self.recentlyLoggedView.delegate = self;
        [self.recentlyLoggedView updateMealTypeName:@"Breakfast"];
        [self.view addSubview:self.recentlyLoggedView];
    }
    
    // 底部导航栏
    self.bottomTabBar = [[BottomTabBarView alloc] init];
    if (self.bottomTabBar) {
        self.bottomTabBar.delegate = self;
        [self.view addSubview:self.bottomTabBar];
    }
    
    // 确保 fabButton 显示在最上层（在所有视图添加后）
    if (self.fabButton) {
        [self.view bringSubviewToFront:self.fabButton];
    }
}

- (void)setupConstraints {
    // ScrollView约束 - 占据整个视图，但底部要留出bottomTabBar的空间
    if (self.scrollView) {
        // ========== Masonry 方式 ==========
        [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.dateLabel.mas_bottom);
            make.leading.trailing.equalTo(self.view);
            if (self.bottomTabBar) {
                make.bottom.equalTo(self.bottomTabBar.mas_top);
            } else {
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            }
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        NSLayoutConstraint *bottomConstraint;
        if (self.bottomTabBar) {
            bottomConstraint = [self.scrollView.bottomAnchor constraintEqualToAnchor:self.bottomTabBar.topAnchor];
        } else {
            bottomConstraint = [self.scrollView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor];
        }
        [NSLayoutConstraint activateConstraints:@[
            [self.scrollView.topAnchor constraintEqualToAnchor:self.dateLabel.bottomAnchor],
            [self.scrollView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
            [self.scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
            bottomConstraint
        ]];
        */
    }
    
    // ContentView约束 - 在ScrollView中，宽度等于ScrollView，高度由内容决定
    if (self.contentView && self.scrollView) {
        // ========== Masonry 方式 ==========
        [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.leading.trailing.bottom.equalTo(self.scrollView);
            make.width.equalTo(self.scrollView);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        [NSLayoutConstraint activateConstraints:@[
            [self.contentView.topAnchor constraintEqualToAnchor:self.scrollView.topAnchor],
            [self.contentView.leadingAnchor constraintEqualToAnchor:self.scrollView.leadingAnchor],
            [self.contentView.trailingAnchor constraintEqualToAnchor:self.scrollView.trailingAnchor],
            [self.contentView.bottomAnchor constraintEqualToAnchor:self.scrollView.bottomAnchor],
            [self.contentView.widthAnchor constraintEqualToAnchor:self.scrollView.widthAnchor]
        ]];
        */
    }
    
    // 圆环视图约束 - 相对于contentView
    if (self.ringView && self.contentView) {
        // ========== Masonry 方式 ==========
        [self.ringView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.equalTo(self.contentView).offset(20);
            make.trailing.equalTo(self.contentView).offset(-20);
            make.top.equalTo(self.contentView).offset(30);
            // 使用宽高比保持圆环比例，高度约为宽度的 0.64 (180/280)
            make.height.equalTo(self.ringView.mas_width).multipliedBy(0.64);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        self.ringView.translatesAutoresizingMaskIntoConstraints = NO;
        [NSLayoutConstraint activateConstraints:@[
            [self.ringView.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
            [self.ringView.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
            [self.ringView.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:30],
            // 使用宽高比保持圆环比例，高度约为宽度的 0.64 (180/280)
            [self.ringView.heightAnchor constraintEqualToAnchor:self.ringView.widthAnchor multiplier:0.64]
        ]];
        */
        
        // 圆环内容视图约束
        if (self.ringContentView) {
            // ========== Masonry 方式 ==========
            [self.ringContentView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.leading.trailing.bottom.equalTo(self.ringView);
            }];
            
            // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
            /*
            self.ringContentView.translatesAutoresizingMaskIntoConstraints = NO;
            [NSLayoutConstraint activateConstraints:@[
                [self.ringContentView.topAnchor constraintEqualToAnchor:self.ringView.topAnchor],
                [self.ringContentView.leadingAnchor constraintEqualToAnchor:self.ringView.leadingAnchor],
                [self.ringContentView.trailingAnchor constraintEqualToAnchor:self.ringView.trailingAnchor],
                [self.ringContentView.bottomAnchor constraintEqualToAnchor:self.ringView.bottomAnchor]
            ]];
            */
        }
    }
    
    // 宏量营养素视图约束 - 相对于contentView
    if (self.macrosView && self.ringView) {
        // ========== Masonry 方式 ==========
        [self.macrosView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.ringView.mas_bottom).offset(40);
            make.leading.equalTo(self.contentView).offset(20);
            make.trailing.equalTo(self.contentView).offset(-20);
            make.height.equalTo(@152);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        [NSLayoutConstraint activateConstraints:@[
            [self.macrosView.topAnchor constraintEqualToAnchor:self.ringView.bottomAnchor constant:40],
            [self.macrosView.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
            [self.macrosView.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
            [self.macrosView.heightAnchor constraintEqualToConstant:152]
        ]];
        */
    }
    
    // 餐点类型选择器约束 - 相对于contentView
    if (self.mealTypeSelector && self.macrosView) {
        // ========== Masonry 方式 ==========
        [self.mealTypeSelector mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.macrosView.mas_bottom).offset(30);
            make.leading.equalTo(self.contentView).offset(20);
            make.trailing.equalTo(self.contentView).offset(-20);
            make.height.equalTo(@32);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        [NSLayoutConstraint activateConstraints:@[
            [self.mealTypeSelector.topAnchor constraintEqualToAnchor:self.macrosView.bottomAnchor constant:30],
            [self.mealTypeSelector.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
            [self.mealTypeSelector.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
            [self.mealTypeSelector.heightAnchor constraintEqualToConstant:32]
        ]];
        */
    }
    
    // 食物图片列表视图约束 - 相对于contentView，高度固定或根据内容自适应
    if (self.foodImagesTableView && self.mealTypeSelector && self.contentView) {
        // 先隐藏recentlyLoggedView，让foodImagesTableView占据更多空间
        if (self.recentlyLoggedView) {
            self.recentlyLoggedView.hidden = YES;
        }
        
        // 计算fabButton需要的高度：按钮高度(59) + 上下间距(20*2) = 99
        CGFloat fabButtonSpace = 99;
        
        // tableView底部距离contentView底部，为fabButton留出空间
        // ========== Masonry 方式 ==========
        [self.foodImagesTableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.mealTypeSelector.mas_bottom).offset(30);
            make.leading.equalTo(self.contentView).offset(20);
            make.trailing.equalTo(self.contentView).offset(-20);
            make.bottom.equalTo(self.contentView).offset(-fabButtonSpace);
            make.height.greaterThanOrEqualTo(@200); // 确保最小高度
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        [NSLayoutConstraint activateConstraints:@[
            [self.foodImagesTableView.topAnchor constraintEqualToAnchor:self.mealTypeSelector.bottomAnchor constant:30],
            [self.foodImagesTableView.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:20],
            [self.foodImagesTableView.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-20],
            [self.foodImagesTableView.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-fabButtonSpace],
            [self.foodImagesTableView.heightAnchor constraintGreaterThanOrEqualToConstant:200] // 确保最小高度
        ]];
        */
        
        // 设置tableView的contentInset，让滚动时底部有空间，避免内容被fabButton遮挡
        [self.foodImagesTableView setContentInset:UIEdgeInsetsMake(0, 0, fabButtonSpace, 0)];
    }
    
    // 最近记录视图约束（暂时隐藏，如果需要可以取消注释）
    /*
    if (self.recentlyLoggedView && self.foodImagesTableView) {
        [self.recentlyLoggedView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.foodImagesTableView.mas_bottom).offset(20);
            make.leading.equalTo(self.view).offset(20);
            make.trailing.equalTo(self.view).offset(-20);
            if (self.bottomTabBar) {
                make.bottom.lessThanOrEqualTo(self.bottomTabBar.mas_top).offset(-20);
            } else {
                make.bottom.lessThanOrEqualTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-20);
            }
        }];
    }
    */
    
    // 底部导航栏约束
    if (self.bottomTabBar) {
        // ========== Masonry 方式 ==========
        [self.bottomTabBar mas_makeConstraints:^(MASConstraintMaker *make) {
            make.leading.trailing.equalTo(self.view);
            make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
            make.height.equalTo(@60);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        [NSLayoutConstraint activateConstraints:@[
            [self.bottomTabBar.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
            [self.bottomTabBar.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
            [self.bottomTabBar.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor],
            [self.bottomTabBar.heightAnchor constraintEqualToConstant:60]
        ]];
        */
    }
    
    // FAB 按钮约束
    if (self.fabButton) {
        // ========== Masonry 方式 ==========
        [self.fabButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.trailing.equalTo(self.view).offset(-20);
            if (self.bottomTabBar) {
                make.bottom.equalTo(self.bottomTabBar.mas_top).offset(-20);
            } else {
                make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom).offset(-20);
            }
            make.width.equalTo(@57);
            make.height.equalTo(@59);
        }];
        
        // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
        /*
        self.fabButton.translatesAutoresizingMaskIntoConstraints = NO;
        [NSLayoutConstraint activateConstraints:@[
            [self.fabButton.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
            [self.fabButton.bottomAnchor constraintEqualToAnchor:self.bottomTabBar ? self.bottomTabBar.topAnchor : self.view.safeAreaLayoutGuide.bottomAnchor constant:-20],
            [self.fabButton.widthAnchor constraintEqualToConstant:57],
            [self.fabButton.heightAnchor constraintEqualToConstant:59]
        ]];
        */
    }
}
#pragma mark - Data Management

- (void)loadDataForDate:(NSDate *)date {
    self.currentDate = date;
    [self updateDateLabel];
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    if ([calendar isDateInToday:date]) {
        self.dailyLog = [DailyLogModel mockDataForToday];
    } else {
        self.dailyLog = [DailyLogModel modelForDate:date];
    }
    
    [self updateUI];
}

- (void)updateDateLabel {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    
    if ([calendar isDateInToday:self.currentDate]) {
        self.dateLabel.text = @"Today";
    } else {
        formatter.dateFormat = @"MMM d";
        self.dateLabel.text = [formatter stringFromDate:self.currentDate];
    }
    
    self.nextDayButton.enabled = [self.currentDate compare:[NSDate date]] != NSOrderedDescending;
}

- (void)updateUI {
    if (!self.dailyLog) return;
    
    // 更新圆环内容
    if (self.ringContentView) {
        [self.ringContentView updateCalories:self.dailyLog.caloriesLeft];
    }
    
    // 更新圆环进度
    if (self.ringView) {
        CGFloat caloriesConsumed = self.dailyLog.caloriesTarget - self.dailyLog.caloriesLeft;
        CGFloat caloriesProgress = self.dailyLog.caloriesTarget > 0 ? caloriesConsumed / self.dailyLog.caloriesTarget : 0.0;
        [self.ringView setProgress:caloriesProgress animated:YES];
    }
    
    // 更新宏量营养素视图
    if (self.macrosView && self.dailyLog.carbs && self.dailyLog.protein && self.dailyLog.fat) {
        [self.macrosView updateWithCarbs:self.dailyLog.carbs 
                                  protein:self.dailyLog.protein 
                                      fat:self.dailyLog.fat];
    }
}
#pragma mark - IBActions

- (IBAction)previousDayTapped:(id)sender {
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDate *previousDate = [calendar dateByAddingUnit:NSCalendarUnitDay value:-1 toDate:self.currentDate options:0];
    [self loadDataForDate:previousDate];
}

- (IBAction)nextDayTapped:(id)sender {
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDate *nextDate = [calendar dateByAddingUnit:NSCalendarUnitDay value:1 toDate:self.currentDate options:0];
    
    if ([nextDate compare:[NSDate date]] == NSOrderedDescending) {
        return;
    }
    
    [self loadDataForDate:nextDate];
}

- (IBAction)fabButtonTapped:(id)sender {
    NSInteger mealIndex = self.mealTypeSelector.selectedIndex == 0 ? 1 : self.mealTypeSelector.selectedIndex;
    [self.foodInputManager showFoodInputWithMealType:mealIndex 
                                                mode:FoodInputModeDetailed
                                   fromViewController:self];
}

#pragma mark - Delegates

- (void)mealTypeSelectorDidSelectIndex:(NSInteger)index {
    NSArray *mealTypes = @[@"All", @"Breakfast", @"Lunch", @"Dinner", @"Snack"];
    NSString *mealTypeName = mealTypes[index];
    
    // 更新最近记录视图
    [self.recentlyLoggedView updateMealTypeName:mealTypeName];
    
    // 更新食物图片列表视图
    [self.foodImagesTableView updateMealTypeIndex:index];
}

- (void)recentlyLoggedViewDidTapAddButton:(NSString *)mealTypeName {
    NSArray *mealTypes = @[@"All", @"Breakfast", @"Lunch", @"Dinner", @"Snack"];
    NSInteger mealIndex = [mealTypes indexOfObject:mealTypeName];
    if (mealIndex == NSNotFound) mealIndex = 1;
    
    [self.foodInputManager showFoodInputWithMealType:mealIndex 
                                                mode:FoodInputModeDetailed 
                                   fromViewController:self];
}

- (void)bottomTabBarDidSelectIndex:(NSInteger)index {
    // 处理底部导航栏点击
    NSArray *tabs = @[@"Daily", @"Fasting", @"Scanner", @"Explore", @"Mine"];
    
    switch (index) {
        case 0: {
            // Daily按钮：使用push方法跳转
            DailyViewController *dailyVC = [[DailyViewController alloc] init];
            [self.navigationController pushViewController:dailyVC animated:YES];
            break;
        }
        case 1: {
            // Fasting按钮：使用present方法跳转
            FastingViewController *fastVC = [[FastingViewController alloc] init];
            UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:fastVC];
            [self presentViewController:navController animated:YES completion:nil];
            break;
        }
        default: {
            // 其他按钮的处理
            NSString *tabName = index < tabs.count ? tabs[index] : @"Unknown";
            
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"导航"
                                                                           message:[NSString stringWithFormat:@"切换到 %@", tabName]
                                                                    preferredStyle:UIAlertControllerStyleAlert];
            
            [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
            
            [self presentViewController:alert animated:YES completion:nil];
            break;
        }
    }
}
    
    

- (void)foodInputManagerDidAddFood:(FoodItem *)food {
    [self.dailyLog addFoodItem:food];
    [self updateUI];
}

@end
