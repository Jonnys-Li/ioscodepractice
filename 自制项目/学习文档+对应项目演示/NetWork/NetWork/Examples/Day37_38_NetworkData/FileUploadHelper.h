//
//  FileUploadHelper.h
//  NetWork - Day37-38 文件上传（multipart/form-data）
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface FileUploadHelper : NSObject

/// 上传单个文件到 URL，multipart/form-data，fileKey 为表单字段名
+ (void)uploadFileURL:(NSURL *)fileURL
               toURL:(NSURL *)uploadURL
             fileKey:(NSString *)fileKey
             fileName:(NSString *)fileName
          completion:(void (^)(NSData * _Nullable data, NSHTTPURLResponse * _Nullable response, NSError * _Nullable error))completion;

/// 使用 NSURLSession 构造 multipart body 并上传（示例：上传 Data）
+ (void)uploadData:(NSData *)data
            toURL:(NSURL *)uploadURL
          fileKey:(NSString *)fileKey
         fileName:(NSString *)fileName
       completion:(void (^)(NSData * _Nullable data, NSHTTPURLResponse * _Nullable response, NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
