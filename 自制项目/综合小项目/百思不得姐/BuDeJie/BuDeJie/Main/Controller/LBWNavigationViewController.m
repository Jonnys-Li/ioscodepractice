#import "LBWNavigationViewController.h"
#import "LBWBarViewController.h"
#import "UIImage+LBWImage.h"
#import "UIBarButtonItem+LBWItem.h"

@interface LBWNavigationViewController () <UINavigationControllerDelegate, UIGestureRecognizerDelegate>
@end

@implementation LBWNavigationViewController

#pragma mark - Life Cycle
+ (void)load {
    [self setupNavigationBarAppearance];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.delegate = self; // 设置代理以监听 push 过程
    [self setupFullscreenPopGesture];
}

#pragma mark - Setup
+ (void)setupNavigationBarAppearance {
    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor = [UIColor systemGray6Color];
    
    appearance.titleTextAttributes = @{
        NSFontAttributeName: [UIFont boldSystemFontOfSize:25]
    };

    UINavigationBar *navBar = [UINavigationBar appearanceWhenContainedInInstancesOfClasses:@[self]];
    navBar.standardAppearance = appearance;
    navBar.scrollEdgeAppearance = appearance;
}

/**
 * 设置全屏滑动返回手势
 */
- (void)setupFullscreenPopGesture {
    // 获取系统默认手势的 target (是一个叫 _UINavigationInteractiveTransition 的私有类对象)
    id target = self.interactivePopGestureRecognizer.delegate;
    
    // 创建全屏 Pan 手势，调用系统的 handleNavigationTransition: 方法
    SEL handler = NSSelectorFromString(@"handleNavigationTransition:");
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:target action:handler];
    
    pan.delegate = self;
    [self.view addGestureRecognizer:pan];
    
    // 禁用系统边缘手势
    self.interactivePopGestureRecognizer.enabled = NO;
}

#pragma mark - Navigation Actions
- (void)pushViewController:(UIViewController *)viewController animated:(BOOL)animated {
    // 如果不是根控制器
    if (self.childViewControllers.count > 0) {
        viewController.hidesBottomBarWhenPushed = YES;
        
        // 设置统一的返回按钮
        viewController.navigationItem.leftBarButtonItem = [self createBackItem];
    }

    [super pushViewController:viewController animated:animated];
}

- (UIBarButtonItem *)createBackItem {
    UIImageSymbolConfiguration *config = [UIImageSymbolConfiguration configurationWithWeight:UIImageSymbolWeightBold];
    UIImage *baseImage = [UIImage systemImageNamed:@"chevron.left" withConfiguration:config];

    UIImage *normalImage = [[baseImage imageWithTintColor:[UIColor blackColor] renderingMode:UIImageRenderingModeAlwaysOriginal]
                            imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    
    UIImage *highlightImage = [[baseImage imageWithTintColor:[UIColor redColor] renderingMode:UIImageRenderingModeAlwaysOriginal]
                               imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];

    return [UIBarButtonItem BackItemWithImage:normalImage
                                      HiImage:highlightImage
                                       Target:self
                                       action:@selector(back)
                             forControlEvents:UIControlEventTouchUpInside
                                        Title:@"返回"];
}

- (void)back {
    [self popViewControllerAnimated:YES];
}

#pragma mark - UIGestureRecognizerDelegate
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)gestureRecognizer {
    // 只有非根控制器才开启滑动返回，防止在首页滑动导致界面“假死”
    return self.childViewControllers.count > 1;
}

#pragma mark - UINavigationControllerDelegate
- (void)navigationController:(UINavigationController *)navigationController
      willShowViewController:(UIViewController *)viewController
                    animated:(BOOL)animated {
    
    LBWBarViewController *tabBarVC = (LBWBarViewController *)self.tabBarController;
    if (![tabBarVC isKindOfClass:[LBWBarViewController class]]) return;

    // 只要栈内控制器数量 > 1，说明正在进入子页面
    BOOL isNotRoot = navigationController.viewControllers.count > 1;
    
    if (isNotRoot) {
        // 立即隐藏，不带动画，防止在转场中看到残留
        [tabBarVC setTabBarHidden:YES animated:NO];
    }
}

- (void)navigationController:(UINavigationController *)navigationController
       didShowViewController:(UIViewController *)viewController
                    animated:(BOOL)animated {
    
    LBWBarViewController *tabBarVC = (LBWBarViewController *)self.tabBarController;
    if (![tabBarVC isKindOfClass:[LBWBarViewController class]]) return;

    // 只有回到第一个页面时，才显示 TabBar
    if (viewController == navigationController.viewControllers.firstObject) {
        [tabBarVC setTabBarHidden:NO animated:YES];
    }
}
@end
