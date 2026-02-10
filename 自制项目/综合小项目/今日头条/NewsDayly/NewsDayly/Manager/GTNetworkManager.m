//
//  GTNetworkManager.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "GTNetworkManager.h"
#import <AFNetworking/AFNetworking.h>
@interface GTNetworkManager()
@property (nonatomic,strong)AFHTTPSessionManager *manager;
@end

@implementation GTNetworkManager
+(instancetype)sharedManager{
    static GTNetworkManager * _instance=nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken,^{
        _instance=[[self alloc ]init];
        
    });
    return _instance;
}
-(instancetype)init
{
    if (self=[super init]) {
        self.manager=[AFHTTPSessionManager manager];
        //常见的资讯类借口一般返回JSON，AFNetworking默认已经处理
        self.manager.responseSerializer.acceptableContentTypes=[NSSet setWithObjects:@"application/json", @"text/javascript",@"text/html",nil];
    }
    return  self;
}

- (void)fetchNewsListDataWithPage:(NSInteger)page success:(GTNetworkSuccessBlock)success failure:(GTNetworkFailureBlock)failure {
    // 这里填写真实的 API 地址（演示用占位符）
    NSString *url = @"https://api.example.com/v1/news/feed";
    NSDictionary *params = @{@"page": @(page), @"device": @"iOS"};
    
    [self.manager GET:url parameters:params headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        // 关键点：调用前先判断 Block 是否存在，避免 crash
                if (success) {
                    success((NSDictionary *)responseObject); // 显式转换类型
                }
                
            } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
                
                if (failure) {
                    failure(error);
                }
            }];
}

-(void)fetchMockListDataWithPage:(NSInteger)page
success:(GTNetworkSuccessBlock)success
failure:(GTNetworkFailureBlock)failure{
    NSString *path=[[NSBundle mainBundle]pathForResource:@"news" ofType:@"json"];
    NSData *data=[NSData dataWithContentsOfFile:path];
    NSDictionary *json=[NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
    if (success) {
        success(json);
    }
}

-(void)fetchMockNewsSuccess:(GTNetworkSuccessBlock)success{
    NSString *path=[[NSBundle mainBundle]pathForResource:@"news" ofType:@"json"];
    if (path) {
        NSData *data=[NSData dataWithContentsOfFile:path];
        if (data) {
            NSError *error = nil;
            NSDictionary *json=[NSJSONSerialization JSONObjectWithData:data options:0 error:&error];
            if (json && success) {
                success(json);
            } else if (error) {
                NSLog(@"解析 JSON 失败: %@", error.localizedDescription);
            }
        } else {
            NSLog(@"无法读取 news.json 文件");
        }
    } else {
        NSLog(@"找不到 news.json 文件");
    }
}
@end
