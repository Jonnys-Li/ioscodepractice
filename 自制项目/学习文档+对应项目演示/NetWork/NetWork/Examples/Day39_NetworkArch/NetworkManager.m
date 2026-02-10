//
//  NetworkManager.m
//  NetWork - Day39 网络层架构
//

#import "NetworkManager.h"
#import <AFNetworking/AFNetworking.h>

@interface NetworkManager ()
@property (nonatomic, strong) AFHTTPSessionManager *sessionManager;
@end

@implementation NetworkManager

+ (instancetype)sharedManager {
    static NetworkManager *one = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        one = [[NetworkManager alloc] init];
    });
    return one;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _baseURLString = @"https://httpbin.org";
        NSURL *baseURL = [NSURL URLWithString:_baseURLString];
        _sessionManager = [[AFHTTPSessionManager alloc] initWithBaseURL:baseURL];
        _sessionManager.requestSerializer = [AFJSONRequestSerializer serializer];
        _sessionManager.responseSerializer = [AFJSONResponseSerializer serializer];
    }
    return self;
}

- (NSURLSessionDataTask *)requestPath:(NSString *)path parameters:(NSDictionary *)params method:(NSString *)method success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    NSString *upper = [method uppercaseString];
    if ([upper isEqualToString:@"GET"]) {
        return [self get:path parameters:params success:success failure:failure];
    }
    if ([upper isEqualToString:@"POST"]) {
        return [self post:path parameters:params success:success failure:failure];
    }
    if (failure) {
        failure([NSError errorWithDomain:@"NetworkManager" code:-1 userInfo:@{ NSLocalizedDescriptionKey: @"不支持的 Method" }]);
    }
    return nil;
}

- (NSURLSessionDataTask *)get:(NSString *)path parameters:(NSDictionary *)params success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    return [self.sessionManager GET:path parameters:params headers:nil progress:nil success:^(NSURLSessionDataTask *t, id obj) {
        if (success) success(obj);
    } failure:^(NSURLSessionDataTask *t, NSError *err) {
        if (failure) failure(err);
    }];
}

- (NSURLSessionDataTask *)post:(NSString *)path parameters:(NSDictionary *)params success:(void (^)(id _Nullable))success failure:(void (^)(NSError *))failure {
    return [self.sessionManager POST:path parameters:params headers:nil progress:nil success:^(NSURLSessionDataTask *t, id obj) {
        if (success) success(obj);
    } failure:^(NSURLSessionDataTask *t, NSError *err) {
        if (failure) failure(err);
    }];
}

@end
