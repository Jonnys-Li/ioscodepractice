//
//  FileDownloadHelper.h
//  NetWork - Day37-38 文件下载到沙盒
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface FileDownloadHelper : NSObject

/// 下载到 Caches 目录，fileName 为空则用 URL 最后一段；完成后回调本地路径或 error
+ (void)downloadURL:(NSURL *)url
       saveFileName:(nullable NSString *)fileName
         completion:(void (^)(NSString * _Nullable localPath, NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
