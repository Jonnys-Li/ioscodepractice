存放单例工具类，如网络请求封装（NetworkManager）、数据持久化（DataManager）
入 Xcode 主界面后，请按照以下步骤操作，我们要开始构建“心脏”——网络请求层。

1. 封装网络请求工具类 (GTNetworkManager)
资讯类应用需要不断地从服务器抓取 JSON。在 MVC 中，我们要避免在 Controller 里直接调用 AFNetworking。

请在 Manager 文件夹下新建一个类：GTNetworkManager (继承自 NSObject)。
```objc
#import <Foundation/Foundation.h>

// 定义请求回调 Block
typedef void(^GTNetworkSuccessBlock)(NSDictionary * _Nullable responseObject);
typedef void(^GTNetworkFailureBlock)(NSError * _Nullable error);

@interface GTNetworkManager : NSObject

// 单例方法
+ (instancetype)sharedManager;

/**
 * 获取首页资讯列表
 * @param page 分页参数
 */
- (void)fetchNewsListDataWithPage:(NSInteger)page 
                          success:(GTNetworkSuccessBlock)success 
                          failure:(GTNetworkFailureBlock)failure;

@end
```
2. 实现单例与请求逻辑
在 GTNetworkManager.m 中，我们需要初始化 AFHTTPSessionManager。使用单例模式可以确保整个 App 共用一个请求池，提高性能。
```
#import "GTNetworkManager.h"
#import <AFNetworking/AFNetworking.h>

@interface GTNetworkManager ()
@property (nonatomic, strong) AFHTTPSessionManager *manager;
@end

@implementation GTNetworkManager

+ (instancetype)sharedManager {
    static GTNetworkManager *_instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _instance = [[self alloc] init];
    });
    return _instance;
}

- (instancetype)init {
    if (self = [super init]) {
        self.manager = [AFHTTPSessionManager manager];
        // 常见的资讯类接口一般返回 JSON，AFNetworking 默认已处理
        self.manager.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/json", @"text/javascript", @"text/html", nil];
    }
    return self;
}

- (void)fetchNewsListDataWithPage:(NSInteger)page success:(GTNetworkSuccessBlock)success failure:(GTNetworkFailureBlock)failure {
    // 这里填写真实的 API 地址（演示用占位符）
    NSString *url = @"https://api.example.com/v1/news/feed";
    NSDictionary *params = @{@"page": @(page), @"device": @"iOS"};
    
    [self.manager GET:url parameters:params headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        if (success) success(responseObject);
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (failure) failure(error);
    }];
}

@end
```
