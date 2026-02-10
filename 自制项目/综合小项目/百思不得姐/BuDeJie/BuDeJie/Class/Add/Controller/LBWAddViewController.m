//
//  LBWAddViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/4.
//

#import "LBWAddViewController.h"
#import "LBWAddView.h"
#import <AFNetworking/AFNetworking.h>
#import <SDWebImage/SDWebImage.h>

#import "LBWBarViewController.h"
@interface LBWAddViewController ()

@property (nonatomic, strong) LBWAddView *adView; // 保存 adView 的引用
@property (nonatomic, weak) NSTimer *timer;
@property (nonatomic, assign) int countDown; // 倒计时数字

@end

@implementation LBWAddViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //加载广告界面
    [self setupadView];
    //加载广告数据-》从服务器中拿到数据-〉查看接口文档 1.判断借口是否正确 2.解析数据 接口html解析成json（看什么数据需要用就取出来）=》请求数据（AFN）
    //导入AFN框架：cocoaPods
    [self loadData];
    
    // 初始化倒计时
    self.countDown = 3;
    
    //创建一个定时器
    self.timer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(timeOff) userInfo:nil repeats:YES];
    
    // 监听跳过按钮的通知
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(jumpToMainViewController) name:@"LBWSkipAdNotification" object:nil];
}

- (void)timeOff {
    // 更新倒计时
    self.countDown--;
    
    // 更新跳过按钮文字
    NSString *title = [NSString stringWithFormat:@"跳过(%d)", self.countDown];
    [self.adView.skipBtn setTitle:title forState:UIControlStateNormal];
    
    if (self.countDown <= 0) {
        // 销毁定时器
        [self.timer invalidate];
        self.timer = nil;
        
        // 跳转到主界面
        [self jumpToMainViewController];
    }
}

- (void)jumpToMainViewController {
    // 销毁定时器
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
    
    // 获取 window（兼容 iOS 13+）
    UIWindow *window = nil;
    if (@available(iOS 13.0, *)) {
        // iOS 13+ 使用 SceneDelegate
        for (UIWindowScene *windowScene in [UIApplication sharedApplication].connectedScenes) {
            if (windowScene.activationState == UISceneActivationStateForegroundActive) {
                window = windowScene.windows.firstObject;
                break;
            }
        }
    } else {
        // iOS 13 以下使用 keyWindow
        window = [UIApplication sharedApplication].keyWindow;
    }
    
    if (window) {
        // 创建主界面控制器
        LBWBarViewController *barVC = [[LBWBarViewController alloc] init];
        
        // 切换根视图控制器，使用淡入淡出动画
        [UIView transitionWithView:window
                          duration:0.3
                           options:UIViewAnimationOptionTransitionCrossDissolve
                        animations:^{
            window.rootViewController = barVC;
        } completion:nil];
    }
}

- (void)dealloc {
    // 移除通知监听
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    // 确保定时器被销毁，避免内存泄漏
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
}
-(void)setupadView
{
    //广告是在启动完成后才加载的
    //方式：
    //1.程序一启动就加入广告界面，窗口根控制器设置为广告控制器（推荐）
    //2.直接在窗口上加一个广告窗口，等几秒过去，在去广告界面移除
    self.view.backgroundColor = [UIColor whiteColor]; // 给个底色防止黑屏
    
    // 创建 adView 并保存为属性，这样可以在 loadData 中使用
    self.adView = [[LBWAddView alloc] initWithFrame:self.view.bounds];
    [self.view addSubview:self.adView];
}
- (void)loadData {
    //静态图片 API（返回 JSON）
    //NSString *url = @"https://picsum.photos/v2/list?page=2&limit=1";
    
    //动态GIF（直接是图片链接）
    NSString *url = @"https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExNHJueGZ6bm93YXp4Z3R4bm93YXp4Z3R4bm93YXp4Z3R4JmVwPXYxX2ludGVybmFsX2dpZl9ieV9pZCZjdD1n/3o7TKMGpxxKQXWNPm8/giphy.gif";
    
    // 判断 URL 是否是直接的图片链接（.gif, .jpg, .png 等）
    NSURL *imageURL = [NSURL URLWithString:url];
    NSString *urlString = imageURL.absoluteString.lowercaseString;
    
    if ([urlString containsString:@".gif"] || 
        [urlString containsString:@".jpg"] || 
        [urlString containsString:@".jpeg"] || 
        [urlString containsString:@".png"] ||
        [urlString containsString:@".webp"]) {
        // 如果是直接的图片链接，直接用 SDWebImage 加载
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.adView.adImgView sd_setImageWithURL:imageURL
                                      placeholderImage:[UIImage imageNamed:@"BuDeJie"]
                                             completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {
                
                if (image) {
                    NSLog(@"图片加载成功，来源: %@", (cacheType == SDImageCacheTypeDisk ? @"磁盘缓存" : @"网络下载"));
                } else if (error) {
                    NSLog(@"图片加载失败: %@", error.localizedDescription);
                }
            }];
        });
    } else {
        // 如果是 JSON API，先请求 JSON 再解析
        AFHTTPSessionManager *mgr = [AFHTTPSessionManager manager];
        
        [mgr GET:url parameters:nil headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
            
            // 1. 拿到数组中的第一项
            NSArray *array = (NSArray *)responseObject;
            if (array.count > 0) {
                NSDictionary *dict = array.firstObject;
                NSString *imgUrlString = dict[@"download_url"];
                
                // 2. 使用已经创建的 adView 的 adImgView 来加载图片
                // 确保在主线程更新 UI
                dispatch_async(dispatch_get_main_queue(), ^{
                    // 使用 SDWebImage 加载图片到 UIImageView
                    // placeholderImage 是网络还没加载出来时的占位图
                    [self.adView.adImgView sd_setImageWithURL:[NSURL URLWithString:imgUrlString]
                                             placeholderImage:[UIImage imageNamed:@"BuDeJie"]
                                                    completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {
                        
                        if (image) {
                            NSLog(@"图片加载成功，来源: %@", (cacheType == SDImageCacheTypeDisk ? @"磁盘缓存" : @"网络下载"));
                        } else if (error) {
                            NSLog(@"图片加载失败: %@", error.localizedDescription);
                        }
                    }];
                });
            }
            
        } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
            NSLog(@"接口请求失败: %@", error.localizedDescription);
        }];
    }
}


@end
