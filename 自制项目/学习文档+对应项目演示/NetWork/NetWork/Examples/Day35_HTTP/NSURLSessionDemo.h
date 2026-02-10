//
//  NSURLSessionDemo.h
//  NetWork - Day35 HTTP/HTTPS 协议基础示例
//  GET/POST、状态码、Header、Body
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSURLSessionDemo : NSObject

/// GET 请求，回调中返回 data、response、error
+ (void)getWithURL:(NSURL *)url completion:(void (^)(NSData * _Nullable data, NSHTTPURLResponse * _Nullable response, NSError * _Nullable error))completion;

/// POST 请求，body 为 JSON 或 form 编码（由 caller 构造 body 和 contentType）
+ (void)postWithURL:(NSURL *)url body:(NSData *)body contentType:(NSString *)contentType completion:(void (^)(NSData * _Nullable data, NSHTTPURLResponse * _Nullable response, NSError * _Nullable error))completion;

/// 示例：请求一个公开 GET 接口并打印状态码与部分 body
+ (void)runGetDemo;

/// 示例：POST 表单或 JSON（示例 URL 需可接受 POST）
+ (void)runPostDemo;

@end

NS_ASSUME_NONNULL_END
