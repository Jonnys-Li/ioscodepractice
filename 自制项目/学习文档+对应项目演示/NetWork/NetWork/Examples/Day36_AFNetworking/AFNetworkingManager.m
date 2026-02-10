//
//  AFNetworkingManager.m
//  NetWork - Day36 AFNetworking 封装
//

#import "AFNetworkingManager.h"
#import <AFNetworking/AFNetworking.h>

@interface AFNetworkingManager ()
@property (nonatomic, strong) AFHTTPSessionManager *sessionManager;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSString *> *commonHeaders;
@end

@implementation AFNetworkingManager

+ (instancetype)sharedManager {
    static AFNetworkingManager *one = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        one = [[AFNetworkingManager alloc] init];
    });
    return one;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _baseURLString = @"https://httpbin.org";
        _timeoutInterval = 30;
        _commonHeaders = [NSMutableDictionary dictionary];
        NSURLSessionConfiguration *config = [NSURLSessionConfiguration defaultSessionConfiguration];
        config.timeoutIntervalForRequest = _timeoutInterval;
        _sessionManager = [[AFHTTPSessionManager alloc] initWithBaseURL:[NSURL URLWithString:_baseURLString] sessionConfiguration:config];
        _sessionManager.requestSerializer = [AFJSONRequestSerializer serializer];
        _sessionManager.responseSerializer = [AFJSONResponseSerializer serializer];
    }
    return self;
}

- (void)setCommonHeaderValue:(NSString *)value forKey:(NSString *)key {
    if (key.length && value) {
        self.commonHeaders[key] = value;
    }
}

- (NSURLSessionDataTask *)get:(NSString *)path parameters:(NSDictionary *)params success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    NSDictionary *headers = self.commonHeaders.count > 0 ? [self.commonHeaders copy] : nil;
    NSURLSessionDataTask *task = [self.sessionManager GET:path
                                               parameters:params
                                                  headers:headers
                                                 progress:nil
                                                  success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        [self handleSuccessWithResponse:(NSHTTPURLResponse *)task.response responseObject:responseObject success:success failure:failure];
    }
                                                  failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (failure) failure([self normalizeError:error response:(NSHTTPURLResponse *)task.response]);
    }];
    return task;
}

- (NSURLSessionDataTask *)post:(NSString *)path parameters:(NSDictionary *)params success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    NSDictionary *headers = self.commonHeaders.count > 0 ? [self.commonHeaders copy] : nil;
    NSURLSessionDataTask *task = [self.sessionManager POST:path
                                                parameters:params
                                                   headers:headers
                                                  progress:nil
                                                   success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        [self handleSuccessWithResponse:(NSHTTPURLResponse *)task.response responseObject:responseObject success:success failure:failure];
    }
                                                   failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if (failure) failure([self normalizeError:error response:(NSHTTPURLResponse *)task.response]);
    }];
    return task;
}

- (void)handleSuccessWithResponse:(NSHTTPURLResponse *)response responseObject:(id)responseObject success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    NSInteger code = response.statusCode;
    if (code >= 200 && code < 300) {
        if (success) success(responseObject);
    } else {
        NSError *err = [NSError errorWithDomain:@"AFNetworkingManager" code:code userInfo:@{ NSLocalizedDescriptionKey: [NSString stringWithFormat:@"HTTP %ld", (long)code], @"responseObject": responseObject ?: @{} }];
        if (failure) failure(err);
    }
}

- (NSError *)normalizeError:(NSError *)error response:(NSHTTPURLResponse *)response {
    if (response) {
        return [NSError errorWithDomain:error.domain code:response.statusCode userInfo:error.userInfo];
    }
    return error;
}

@end
