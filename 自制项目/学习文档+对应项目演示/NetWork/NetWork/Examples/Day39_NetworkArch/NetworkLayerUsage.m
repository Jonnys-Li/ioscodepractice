//
//  NetworkLayerUsage.m
//  NetWork - Day39 网络层调用示例
//

#import "NetworkLayerUsage.h"
#import "NetworkManager.h"
#import "APIConfig.h"

@implementation NetworkLayerUsage

+ (void)callLoginWithUsername:(NSString *)username password:(NSString *)password {
    [[NetworkManager sharedManager] requestPath:[APIConfig pathLogin]
                                     parameters:@{ @"username": username ?: @"", @"password": password ?: @"" }
                                         method:[APIConfig methodLogin]
                                        success:^(id responseObject) {
        NSLog(@"登录成功: %@", responseObject);
    }
                                        failure:^(NSError *error) {
        NSLog(@"登录失败: %@", error);
    }];
}

+ (void)callListWithPage:(NSInteger)page {
    [[NetworkManager sharedManager] get:[APIConfig pathList]
                             parameters:@{ @"page": @(page) }
                                success:^(id responseObject) {
        NSLog(@"列表成功: %@", responseObject);
    }
                                failure:^(NSError *error) {
        NSLog(@"列表失败: %@", error);
    }];
}

+ (void)callUserInfo {
    [[NetworkManager sharedManager] get:[APIConfig pathUserInfo]
                             parameters:nil
                                success:^(id responseObject) {
        NSLog(@"用户信息: %@", responseObject);
    }
                                failure:^(NSError *error) {
        NSLog(@"用户信息失败: %@", error);
    }];
}

@end
