//
//  FileDownloadHelper.m
//  NetWork - Day37-38 文件下载
//

#import "FileDownloadHelper.h"

@implementation FileDownloadHelper

+ (void)downloadURL:(NSURL *)url saveFileName:(NSString *)fileName completion:(void (^)(NSString * _Nullable, NSError * _Nullable))completion {
    if (!url || !completion) return;
    NSString *name = fileName.length > 0 ? fileName : url.lastPathComponent;
    NSString *caches = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
    NSString *destPath = [caches stringByAppendingPathComponent:name];
    NSURLSessionDownloadTask *task = [[NSURLSession sharedSession] downloadTaskWithURL:url completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{ completion(nil, error); });
            return;
        }
        NSError *moveError = nil;
        if ([[NSFileManager defaultManager] fileExistsAtPath:destPath]) {
            [[NSFileManager defaultManager] removeItemAtPath:destPath error:nil];
        }
        [[NSFileManager defaultManager] moveItemAtURL:location toURL:[NSURL fileURLWithPath:destPath] error:&moveError];
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(moveError ? nil : destPath, moveError);
        });
    }];
    [task resume];
}

@end
