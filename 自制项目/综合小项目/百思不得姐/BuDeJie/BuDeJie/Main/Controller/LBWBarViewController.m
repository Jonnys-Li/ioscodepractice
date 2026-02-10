//
//  LBWBarViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "LBWBarViewController.h"
#import "LBWEssenceViewController.h"
#import "LBWFriendTrendViewController.h"
#import "LBWMeViewController.h"
#import "LBWPublishViewController.h"
#import "LBWNewViewController.h"
#import "UIImage+LBWImage.h"
#import "LBWTabBar.h"
#import "LBWNavigationViewController.h"
#import <Masonry/Masonry.h>

@interface LBWBarViewController () <UITabBarControllerDelegate, LBWTabBarDelegate>

@property (nonatomic, strong) LBWTabBar *customTabBar;
@property (nonatomic, strong) MASConstraint *customTabBarHeightConstraint;
@property (nonatomic, assign) CGFloat lastTabBarHeight;

@end

@implementation LBWBarViewController

#pragma mark - Lifecycle

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupAllChildViewControllers];
    [self setupAllChildViewControllerTitles];
    [self setupCustomTabBar];
    [self setupCustomTabBarButtons];
    [self updateTabBarLayout];
    self.selectedIndex = 0;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self ensureTabBarAppearance];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [self ensureTabBarAppearance];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
}

#pragma mark - Setup Methods

- (void)setupAllChildViewControllers {
    // 1. 精华
    LBWEssenceViewController *essenVC = [[LBWEssenceViewController alloc] init];
    LBWNavigationViewController *nav1 = [[LBWNavigationViewController alloc] initWithRootViewController:essenVC];
    [self addChildViewController:nav1];
   
    // 2. 新帖
    LBWNewViewController *newVC = [[LBWNewViewController alloc] init];
    LBWNavigationViewController *nav2 = [[LBWNavigationViewController alloc] initWithRootViewController:newVC];
    [self addChildViewController:nav2];

    // 3. 发布（占位控制器）
    UITabBarItem *publishItem = [[UITabBarItem alloc] initWithTitle:nil 
                                                               image:[UIImage imageTintedWithName:@"plus.circle.fill" scale:2.5 tintColor:[UIColor redColor]] 
                                                       selectedImage:[UIImage imageTintedWithName:@"plus.circle.fill" scale:2.5 tintColor:[UIColor redColor]]];
    publishItem.imageInsets = UIEdgeInsetsMake(15, 0, -15, 0);
    UIViewController *placeholderVC = [[UIViewController alloc] init];
    placeholderVC.tabBarItem = publishItem;
    [self addChildViewController:placeholderVC];

    // 4. 关注
    LBWFriendTrendViewController *friendVC = [[LBWFriendTrendViewController alloc] init];
    LBWNavigationViewController *nav3 = [[LBWNavigationViewController alloc] initWithRootViewController:friendVC];
    [self addChildViewController:nav3];

    // 5. 我的
    LBWMeViewController *meVC = [[LBWMeViewController alloc] init];
    LBWNavigationViewController *nav4 = [[LBWNavigationViewController alloc] initWithRootViewController:meVC];
    [self addChildViewController:nav4];
}

- (void)setupAllChildViewControllerTitles {
    NSArray *titles = @[@"精华", @"新帖", @"", @"关注", @"我的"];
    NSArray *imageNames = @[@"house", @"clock", @"", @"heart", @"person"];
    NSArray *selectedImageNames = @[@"house.fill", @"clock.fill", @"", @"heart.fill", @"person.fill"];
    
    for (NSInteger i = 0; i < self.childViewControllers.count; i++) {
        if (i == 2) continue; // 跳过发布按钮占位控制器
        
        LBWNavigationViewController *nav = self.childViewControllers[i];
        nav.tabBarItem.title = titles[i];
        nav.tabBarItem.image = [UIImage imageOriginalWithName:imageNames[i]];
        nav.tabBarItem.selectedImage = [UIImage imageOriginalWithName:selectedImageNames[i]];
    }
}

- (void)setupCustomTabBar {
    [self hideSystemTabBar];
    [self createCustomTabBar];
    [self setupCustomTabBarConstraints];
    self.delegate = self;
}

- (void)hideSystemTabBar {
    self.tabBar.hidden = YES;
    if (@available(iOS 13.0, *)) {
        UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
        [appearance configureWithOpaqueBackground];
        appearance.backgroundColor = [UIColor whiteColor];
        self.tabBar.standardAppearance = appearance;
        self.tabBar.scrollEdgeAppearance = appearance;
    }
    self.tabBar.translucent = NO;
    self.tabBar.backgroundColor = [UIColor whiteColor];
}

- (void)createCustomTabBar {
    self.customTabBar = [[LBWTabBar alloc] init];
    self.customTabBar.delegate = self;
    
    __weak typeof(self) weakSelf = self;
    self.customTabBar.publishButtonClickBlock = ^{
        [weakSelf presentPublishViewController];
    };
    
    [self.view addSubview:self.customTabBar];
}
-(UIWindow *)getSceneWindow
{
    // 1. 获取所有连接的场景
    NSSet<UIScene *> *scenes = [UIApplication sharedApplication].connectedScenes;

    // 2. 遍历并找到活跃的窗口场景 (UIWindowScene)
    for (UIScene *scene in scenes) {
        // 这里的判断条件很棒：活跃状态 + 是窗口场景
        if (scene.activationState == UISceneActivationStateForegroundActive && [scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            
            // 3. 遍历这个场景下的所有窗口
            for (UIWindow *window in windowScene.windows) {
                if (window.isKeyWindow) {
                    NSLog(@"找到了当前的窗口：%@", window);
                    return window;
                }
            }
        }
    }
    
    // --- 兜底逻辑：如果上面没找到 keyWindow ---
    // 比如在非活跃状态下，我们可以直接取第一个场景的第一个 window
    UIWindowScene *fallbackScene = (UIWindowScene *)scenes.anyObject;
    if ([fallbackScene isKindOfClass:[UIWindowScene class]]) {
        return fallbackScene.windows.firstObject;
    }

    return nil; // 实在没招了再返回 nil
}

- (void)setupCustomTabBarConstraints {
    CGFloat safeAreaBottom = 0;
    UIWindow *safeWindow=[self getSceneWindow];
        safeAreaBottom = safeWindow.safeAreaInsets.bottom;

    CGFloat tabBarHeight = 49.0;
    CGFloat totalHeight = tabBarHeight + safeAreaBottom;
    self.lastTabBarHeight = totalHeight;
    
    [self.customTabBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.leading.trailing.equalTo(self.view);
        make.bottom.equalTo(self.view);
        self.customTabBarHeightConstraint = make.height.mas_equalTo(totalHeight);
    }];
}

- (void)setupCustomTabBarButtons {
    NSArray *titles = @[@"精华", @"新帖", @"", @"关注", @"我的"];
    
    for (NSInteger i = 0; i < self.childViewControllers.count; i++) {
        UIViewController *vc = self.childViewControllers[i];
        BOOL isPublish = (i == 2);
        
        [self.customTabBar addTabBarButtonWithTitle:isPublish ? nil : titles[i]
                                              image:vc.tabBarItem.image
                                      selectedImage:vc.tabBarItem.selectedImage
                                         isPublish:isPublish];
    }
    
    [self.customTabBar setSelectedIndex:0];
}

#pragma mark - Layout Updates

- (void)updateTabBarLayout {
    if (!self.customTabBar || self.customTabBar.hidden) {
        return;
    }
    
    [self updateTabBarHeight];
    [self ensureTabBarOnTop];
}

- (void)updateTabBarHeight {
    if (!self.customTabBarHeightConstraint) {
        return;
    }
    
    CGFloat safeAreaBottom = 0;
    UIWindow *safeWindow=[self getSceneWindow];
        safeAreaBottom = self.view.window.safeAreaInsets.bottom;

    
    CGFloat tabBarHeight = 49.0;
    CGFloat totalHeight = tabBarHeight + safeAreaBottom;
    
    if (ABS(self.lastTabBarHeight - totalHeight) > 0.1) {
        self.lastTabBarHeight = totalHeight;
        self.customTabBarHeightConstraint.mas_equalTo(totalHeight);
        [self.view layoutIfNeeded];
    }
}

- (void)ensureTabBarOnTop {
    if (self.customTabBar.superview != self.view || 
        [self.view.subviews indexOfObject:self.customTabBar] != self.view.subviews.count - 1) {
        [self.view bringSubviewToFront:self.customTabBar];
    }
}

- (void)ensureTabBarAppearance {
    if (self.customTabBar) {
        self.customTabBar.backgroundColor = [UIColor whiteColor];
        self.customTabBar.alpha = 1.0;
        self.customTabBar.opaque = YES;
        self.customTabBar.layer.backgroundColor = [UIColor whiteColor].CGColor;
        self.customTabBar.layer.opacity = 1.0;
    }
    
    self.tabBar.hidden = YES;
    if (@available(iOS 13.0, *)) {
        UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
        [appearance configureWithOpaqueBackground];
        appearance.backgroundColor = [UIColor whiteColor];
        self.tabBar.standardAppearance = appearance;
        self.tabBar.scrollEdgeAppearance = appearance;
    }
    self.tabBar.translucent = NO;
    self.tabBar.backgroundColor = [UIColor whiteColor];
}

#pragma mark - UITabBarControllerDelegate

- (BOOL)tabBarController:(UITabBarController *)tabBarController shouldSelectViewController:(UIViewController *)viewController {
    NSInteger index = [self.viewControllers indexOfObject:viewController];
    if (index == 2) {
        [self presentPublishViewController];
        return NO;
    }
    return YES;
}

#pragma mark - LBWTabBarDelegate

- (void)tabBar:(LBWTabBar *)tabBar didSelectIndex:(NSInteger)index {
    self.selectedIndex = index;
    [self.customTabBar setSelectedIndex:index];
}

- (void)tabBarDidClickPublishButton:(LBWTabBar *)tabBar {
    [self presentPublishViewController];
}

#pragma mark - Actions

- (void)presentPublishViewController {
    LBWPublishViewController *publishVC = [[LBWPublishViewController alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:publishVC];
    [self presentViewController:nav animated:YES completion:nil];
}

- (void)setTabBarHidden:(BOOL)hidden animated:(BOOL)animated {
    if (!self.customTabBar || self.customTabBar.hidden == hidden) {
        return;
    }
    
    self.customTabBar.hidden = hidden;
    self.customTabBar.alpha = hidden ? 0.0 : 1.0;
}

@end
