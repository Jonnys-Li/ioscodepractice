//
//  NetWorkManager.m
//  NetworkManager
//
//  Created by zjs on 2026/1/16.
//
/**
 
 ### 代码实践：实现一个 NetworkManager 类，要求：实现一个异步网络请求方法，使用 Block 回调支持成功和失败两种回调避免循环引用处理 Block 为空的情况接口成功后刷新当前页面的一个UILabel文案网络接口，可以使用延迟方法dispatch_after模拟
 */



#import "NetWorkManager.h"

@implementation NetWorkManager


+ (instancetype)sharedManager{
    static NetWorkManager *instance=nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance=[[NetWorkManager alloc]init];
    });
    return instance;
}

- (void)fetchDataWithUrl:(NSString *)urlStr success:(SuccessBlock)success failure:(FailureBlock)faliure{
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)),dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0),^{
        if (faliure) {
            NSError *error=[NSError errorWithDomain:@"Com.test.netwrok" code:-1 userInfo:@{NSLocalizedDescriptionKey:@"网络连接失败"}];
            dispatch_async(dispatch_get_main_queue(),^{
                faliure(error);
                return;
            });
            
        }
            if (success) {
                NSDictionary *mockData=@{@"title":@"这是一段文字"};
                dispatch_async(dispatch_get_main_queue(), ^{
                    success(mockData);
                });
            }
    });
}

@end
