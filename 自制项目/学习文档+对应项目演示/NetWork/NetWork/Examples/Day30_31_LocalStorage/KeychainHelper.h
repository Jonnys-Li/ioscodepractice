//
//  KeychainHelper.h
//  NetWork - Day30-31 本地存储示例
//  Keychain 封装：保存/读取/删除密码或 token
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface KeychainHelper : NSObject

/// 保存字符串到 Keychain（如 password、token）
/// service：一般用 bundleId 或业务标识；account：如 "token"、"password"
+ (BOOL)saveString:(NSString *)value forService:(NSString *)service account:(NSString *)account;

/// 从 Keychain 读取字符串
+ (nullable NSString *)stringForService:(NSString *)service account:(NSString *)account;

/// 删除指定 service+account 的项
+ (BOOL)deleteForService:(NSString *)service account:(NSString *)account;

/// 保存 Data（如 NSKeyedArchiver 归档后的 token）
+ (BOOL)saveData:(NSData *)data forService:(NSString *)service account:(NSString *)account;

/// 读取 Data
+ (nullable NSData *)dataForService:(NSString *)service account:(NSString *)account;

@end

NS_ASSUME_NONNULL_END
