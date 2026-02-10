#import "FPSMonitor.h"

// --- 弱代理对象，解决 CADisplayLink 强引用 target 导致的内存泄漏 ---
@interface FPSWeakProxy : NSProxy
@property (nonatomic, weak, readonly) id target;
+ (instancetype)proxyWithTarget:(id)target;
@end

@implementation FPSWeakProxy
+ (instancetype)proxyWithTarget:(id)target { return [[self alloc] initWithTarget:target]; }
- (instancetype)initWithTarget:(id)target { _target = target; return self; }
- (NSMethodSignature *)methodSignatureForSelector:(SEL)sel { return [self.target methodSignatureForSelector:sel]; }
- (void)forwardInvocation:(NSInvocation *)inv { [inv invokeWithTarget:self.target]; }
@end

// --- FPSMonitor 实现 ---
@interface FPSMonitor () {
    CADisplayLink *_link;
    NSUInteger _count;
    NSTimeInterval _lastTimestamp;
    UIWindow *_window;
    UILabel *_fpsLabel;
}
@end

@implementation FPSMonitor

+ (instancetype)sharedMonitor {
    static FPSMonitor *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[FPSMonitor alloc] init];
    });
    return instance;
}

- (void)setupWindow {
    if (_window) return;

    // 1. 动态获取当前活跃的 WindowScene
    UIWindowScene *activeScene = nil;
    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive && [scene isKindOfClass:[UIWindowScene class]]) {
                activeScene = (UIWindowScene *)scene;
                break;
            }
        }
    }

    // 2. 如果启动瞬间没找到 Active Scene，尝试取第一个
    if (!activeScene) {
        activeScene = (UIWindowScene *)[UIApplication sharedApplication].connectedScenes.anyObject;
    }
    
    // 如果依然没有 Scene，说明环境未就绪
    if (!activeScene) return;

    // 3. 创建并配置 Window
    _window = [[UIWindow alloc] initWithWindowScene:activeScene];
    // 避开灵动岛和状态栏，设置在屏幕右侧
    CGFloat screenWidth = activeScene.screen.bounds.size.width;
    _window.frame = CGRectMake(screenWidth - 65, 120, 55, 22);
    _window.windowLevel = UIWindowLevelStatusBar + 1000;
    _window.backgroundColor = [UIColor colorWithWhite:0 alpha:0.8];
    _window.layer.cornerRadius = 5;
    _window.layer.masksToBounds = YES;
    _window.userInteractionEnabled = NO; // 不响应点击，不影响 App 操作

    // 4. 必须设置一个空的 RootViewController (iOS 15+ 强制要求)
    _window.rootViewController = [UIViewController new];

    // 5. 配置 Label
    _fpsLabel = [[UILabel alloc] initWithFrame:_window.bounds];
    _fpsLabel.textColor = [UIColor whiteColor];
    _fpsLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
    _fpsLabel.textAlignment = NSTextAlignmentCenter;
    _fpsLabel.text = @"-- FPS";
    [_window addSubview:_fpsLabel];
}

- (void)show {
    // 确保在主线程执行
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!self->_window) {
            [self setupWindow];
        }
        
        if (!self->_window) return;

        self->_window.hidden = NO;
        // 关键：确保在 Scene 架构下 Window 被激活
        [self->_window makeKeyAndVisible];

        if (self->_link) [self->_link invalidate];
        
        // 使用弱代理启动 DisplayLink
        FPSWeakProxy *proxy = [FPSWeakProxy proxyWithTarget:self];
        self->_link = [CADisplayLink displayLinkWithTarget:proxy selector:@selector(tick:)];
        [self->_link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
    });
}

- (void)hide {
    _window.hidden = YES;
    [_link invalidate];
    _link = nil;
}

- (void)tick:(CADisplayLink *)link {
    if (_lastTimestamp == 0) {
        _lastTimestamp = link.timestamp;
        return;
    }
    
    _count++;
    NSTimeInterval delta = link.timestamp - _lastTimestamp;
    if (delta < 1.0) return; // 每秒更新一次
    
    float fps = _count / delta;
    _count = 0;
    _lastTimestamp = link.timestamp;
    
    [self updateLabel:fps];
}

- (void)updateLabel:(float)fps {
    int intFPS = (int)round(fps);
    _fpsLabel.text = [NSString stringWithFormat:@"%d FPS", intFPS];
    
    if (intFPS >= 55) {
        _fpsLabel.textColor = [UIColor greenColor];
    } else if (intFPS >= 45) {
        _fpsLabel.textColor = [UIColor yellowColor];
    } else {
        _fpsLabel.textColor = [UIColor redColor];
    }
}

@end
