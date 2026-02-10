//
//  APIConfig.h
//  NetWork - Day39 网络层架构，API 配置
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// API 路径与 Method 集中配置，便于扩展
@interface APIConfig : NSObject

/// 示例：登录
+ (NSString *)pathLogin;
+ (NSString *)methodLogin;

/// 示例：列表
+ (NSString *)pathList;
+ (NSString *)methodList;

/// 示例：用户信息
+ (NSString *)pathUserInfo;
+ (NSString *)methodUserInfo;

@end

NS_ASSUME_NONNULL_END
