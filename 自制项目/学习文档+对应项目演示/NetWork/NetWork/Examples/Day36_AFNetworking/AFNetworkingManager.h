//
//  AFNetworkingManager.h
//  NetWork - Day36 AFNetworking 封装
//  单例、BaseURL、通用 Header、GET/POST、统一错误与状态码处理
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AFNetworkingManager : NSObject

@property (nonatomic, copy) NSString *baseURLString;
@property (nonatomic, assign) NSTimeInterval timeoutInterval;

+ (instancetype)sharedManager;

/// 设置通用 Header（如 Token、AppVersion）
- (void)setCommonHeaderValue:(NSString *)value forKey:(NSString *)key;

/// GET
- (NSURLSessionDataTask *)get:(NSString *)path
                   parameters:(nullable NSDictionary *)params
                      success:(void (^)(id _Nullable responseObject))success
                      failure:(void (^)(NSError *error))failure;

/// POST（body 为 JSON）
- (NSURLSessionDataTask *)post:(NSString *)path
                    parameters:(nullable NSDictionary *)params
                       success:(void (^)(id _Nullable responseObject))success
                       failure:(void (^)(NSError *error))failure;

@end

NS_ASSUME_NONNULL_END
