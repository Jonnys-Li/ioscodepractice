//
//  SandboxHelper.h
//  NetWork - Day30-31 本地存储示例
//  沙盒路径与文件读写
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SandboxHelper : NSObject

/// 获取 Documents 目录路径
+ (NSString *)documentsPath;

/// 获取 Library/Caches 目录路径
+ (NSString *)cachesPath;

/// 获取 tmp 目录路径
+ (NSString *)tmpPath;

/// 打印沙盒主要路径（便于调试）
+ (void)printSandboxPaths;

/// 在 Documents 下创建文件并写入字符串
+ (BOOL)writeString:(NSString *)content toFile:(NSString *)fileName;

/// 从 Documents 下读取文件内容
+ (nullable NSString *)readStringFromFile:(NSString *)fileName;

/// 在指定目录下写入 Data
+ (BOOL)writeData:(NSData *)data toPath:(NSString *)path;

/// 从指定路径读取 Data
+ (nullable NSData *)readDataFromPath:(NSString *)path;

@end

NS_ASSUME_NONNULL_END
