//
//  NSURLSessionDemo.m
//  NetWork - Day35 HTTP/HTTPS 协议基础示例
//

#import "NSURLSessionDemo.h"

@implementation NSURLSessionDemo

+ (void)getWithURL:(NSURL *)url completion:(void (^)(NSData * _Nullable, NSHTTPURLResponse * _Nullable, NSError * _Nullable))completion {
    if (!url || !completion) return;
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        NSHTTPURLResponse *http = (NSHTTPURLResponse *)response;
        completion(data, http, error);
    }];
    [task resume];
}

+ (void)postWithURL:(NSURL *)url body:(NSData *)body contentType:(NSString *)contentType completion:(void (^)(NSData * _Nullable, NSHTTPURLResponse * _Nullable, NSError * _Nullable))completion {
    if (!url || !completion) return;
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
    request.HTTPMethod = @"POST";
    if (contentType.length) {
        [request setValue:contentType forHTTPHeaderField:@"Content-Type"];
    }
    if (body.length) {
        request.HTTPBody = body;
        [request setValue:[@(body.length) stringValue] forHTTPHeaderField:@"Content-Length"];
    }
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        NSHTTPURLResponse *http = (NSHTTPURLResponse *)response;
        completion(data, http, error);
    }];
    [task resume];
}

+ (void)runGetDemo {
    // 使用公开的 JSON 占位接口（HTTPS，系统会做证书校验）
    NSURL *url = [NSURL URLWithString:@"https://httpbin.org/get"];
    [self getWithURL:url completion:^(NSData *data, NSHTTPURLResponse *response, NSError *error) {
        if (error) {
            NSLog(@"GET error: %@", error);
            return;
        }
        NSLog(@"GET status: %ld", (long)response.statusCode);
        if (response.allHeaderFields[@"Content-Type"]) {
            NSLog(@"Content-Type: %@", response.allHeaderFields[@"Content-Type"]);
        }
        if (data.length > 0) {
            NSString *s = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            NSLog(@"Body preview: %@", s.length > 200 ? [s substringToIndex:200] : s);
        }
    }];
}

+ (void)runPostDemo {
    NSURL *url = [NSURL URLWithString:@"https://httpbin.org/post"];
    NSDictionary *params = @{ @"key": @"value" };
    NSError *err = nil;
    NSData *body = [NSJSONSerialization dataWithJSONObject:params options:0 error:&err];
    if (err) return;
    [self postWithURL:url body:body contentType:@"application/json" completion:^(NSData *data, NSHTTPURLResponse *response, NSError *error) {
        if (error) {
            NSLog(@"POST error: %@", error);
            return;
        }
        NSLog(@"POST status: %ld", (long)response.statusCode);
        if (data.length > 0) {
            NSString *s = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            NSLog(@"POST body preview: %@", s.length > 300 ? [s substringToIndex:300] : s);
        }
    }];
}

@end
