//
//  SandboxHelper.m
//  NetWork - Day30-31 本地存储示例
//

#import "SandboxHelper.h"

@implementation SandboxHelper

+ (NSString *)documentsPath {
    return [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
}

+ (NSString *)cachesPath {
    return [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
}

+ (NSString *)tmpPath {
    return NSTemporaryDirectory();
}

+ (void)printSandboxPaths {
    NSLog(@"Documents: %@", [self documentsPath]);
    NSLog(@"Caches: %@", [self cachesPath]);
    NSLog(@"tmp: %@", [self tmpPath]);
}

+ (NSString *)fullPathInDocuments:(NSString *)fileName {
    return [[self documentsPath] stringByAppendingPathComponent:fileName];
}

+ (BOOL)writeString:(NSString *)content toFile:(NSString *)fileName {
    if (!content || !fileName.length) return NO;
    NSString *path = [self fullPathInDocuments:fileName];
    NSError *error = nil;
    [content writeToFile:path atomically:YES encoding:NSUTF8StringEncoding error:&error];
    if (error) {
        NSLog(@"SandboxHelper writeString error: %@", error);
        return NO;
    }
    return YES;
}

+ (NSString *)readStringFromFile:(NSString *)fileName {
    if (!fileName.length) return nil;
    NSString *path = [self fullPathInDocuments:fileName];
    NSError *error = nil;
    NSString *content = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:&error];
    if (error) {
        NSLog(@"SandboxHelper readString error: %@", error);
        return nil;
    }
    return content;
}

+ (BOOL)writeData:(NSData *)data toPath:(NSString *)path {
    if (!data || !path.length) return NO;
    NSError *error = nil;
    [data writeToFile:path options:NSDataWritingAtomic error:&error];
    if (error) {
        NSLog(@"SandboxHelper writeData error: %@", error);
        return NO;
    }
    return YES;
}

+ (NSData *)readDataFromPath:(NSString *)path {
    if (!path.length) return nil;
    return [NSData dataWithContentsOfFile:path];
}

@end
