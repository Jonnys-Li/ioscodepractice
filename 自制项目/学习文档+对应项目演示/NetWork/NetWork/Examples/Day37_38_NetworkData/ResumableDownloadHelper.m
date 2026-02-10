//
//  ResumableDownloadHelper.m
//  NetWork - Day37-38 断点续传
//

#import "ResumableDownloadHelper.h"

@interface ResumableDownloadHelper ()
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDownloadTask *task;
@property (nonatomic, assign, readwrite) BOOL isDownloading;
@end

@implementation ResumableDownloadHelper

- (instancetype)initWithURL:(NSURL *)url {
    self = [super init];
    if (self) {
        _downloadURL = [url copy];
        _isDownloading = NO;
        _session = [NSURLSession sessionWithConfiguration:[NSURLSessionConfiguration defaultSessionConfiguration] delegate:nil delegateQueue:nil];
    }
    return self;
}

- (NSString *)resumeDataPath {
    NSString *caches = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
    NSString *name = [self.downloadURL.lastPathComponent stringByAppendingString:@".resumeData"];
    return [caches stringByAppendingPathComponent:name];
}

- (void)start {
    if (self.isDownloading) return;
    self.isDownloading = YES;
    NSData *resumeData = [NSData dataWithContentsOfFile:[self resumeDataPath]];
    if (resumeData.length > 0) {
        self.task = [self.session downloadTaskWithResumeData:resumeData completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error) {
            [self handleCompletion:location error:error];
        }];
        [[NSFileManager defaultManager] removeItemAtPath:[self resumeDataPath] error:nil];
    } else {
        self.task = [self.session downloadTaskWithURL:self.downloadURL completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error) {
            [self handleCompletion:location error:error];
        }];
    }
    [self.task resume];
}

- (void)pause {
    if (!self.task) return;
    __weak typeof(self) wself = self;
    [self.task cancelByProducingResumeData:^(NSData *resumeData) {
        if (resumeData.length > 0) {
            [resumeData writeToFile:[wself resumeDataPath] atomically:YES];
        }
        wself.task = nil;
        wself.isDownloading = NO;
    }];
}

- (void)handleCompletion:(NSURL *)location error:(NSError *)error {
    self.isDownloading = NO;
    self.task = nil;
    if (self.completionBlock) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.completionBlock(location, error);
        });
    }
}

@end
