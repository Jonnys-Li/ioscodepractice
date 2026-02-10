//
//  JSONParseDemo.h
//  NetWork - Day37-38 JSON 解析示例
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JSONParseDemo : NSObject

/// 请求一个返回 JSON 的接口，解析为字典并回调（示例用 httpbin 等）
+ (void)fetchJSONFromURL:(NSURL *)url
              completion:(void (^)(NSDictionary * _Nullable json, NSError * _Nullable error))completion;

/// 将 NSData 解析为 JSON 对象（字典或数组）
+ (id _Nullable)jsonObjectWithData:(NSData *)data error:(NSError * _Nullable *)error;

@end

NS_ASSUME_NONNULL_END
