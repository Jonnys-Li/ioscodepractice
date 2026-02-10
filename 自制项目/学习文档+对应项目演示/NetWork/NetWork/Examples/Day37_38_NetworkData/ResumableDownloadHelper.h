//
//  ResumableDownloadHelper.h
//  NetWork - Day37-38 断点续传
//  支持暂停/继续，resumeData 写入 Caches
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface ResumableDownloadHelper : NSObject

@property (nonatomic, copy) NSURL *downloadURL;
@property (nonatomic, copy, nullable) void (^progressBlock)(int64_t written, int64_t total);
@property (nonatomic, copy, nullable) void (^completionBlock)(NSURL * _Nullable location, NSError * _Nullable error);

/// 使用 Caches 下以 URL 的 lastPathComponent 命名的 resumeData 文件路径
- (instancetype)initWithURL:(NSURL *)url;

/// 开始或继续下载
- (void)start;

/// 暂停并保存 resumeData 到 Caches
- (void)pause;

/// 是否正在下载
@property (nonatomic, assign, readonly) BOOL isDownloading;

@end

NS_ASSUME_NONNULL_END
