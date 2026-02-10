//
//  NetworkManager.h
//  NetWork - Day39 网络层架构
//  统一发起请求、解析 JSON、成功/失败回调
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NetworkManager : NSObject

@property (nonatomic, copy) NSString *baseURLString;

+ (instancetype)sharedManager;

/// 统一请求：path、params、method（GET/POST），成功回调 responseObject（多为字典），失败回调 error
- (NSURLSessionDataTask *)requestPath:(NSString *)path
                           parameters:(nullable NSDictionary *)params
                               method:(NSString *)method
                              success:(void (^)(id _Nullable responseObject))success
                              failure:(void (^)(NSError *error))failure;

/// 便捷 GET
- (NSURLSessionDataTask *)get:(NSString *)path
                   parameters:(nullable NSDictionary *)params
                      success:(void (^)(id _Nullable responseObject))success
                      failure:(void (^)(NSError *error))failure;

/// 便捷 POST
- (NSURLSessionDataTask *)post:(NSString *)path
                    parameters:(nullable NSDictionary *)params
                       success:(void (^)(id _Nullable responseObject))success
                       failure:(void (^)(NSError *error))failure;

@end

NS_ASSUME_NONNULL_END
