//
//  UserDefaultsDemo.h
//  NetWork - Day30-31 本地存储示例
//  NSUserDefaults 存取简单配置
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface UserDefaultsDemo : NSObject

/// 保存上次使用的主题（示例 key）
+ (void)saveLastTheme:(NSString *)theme;
+ (nullable NSString *)lastTheme;

/// 保存开关状态
+ (void)setOn:(BOOL)on forKey:(NSString *)key;
+ (BOOL)isOnForKey:(NSString *)key;

/// 演示：读写并打印（便于在 viewDidLoad 等处调用观察）
+ (void)runDemo;

@end

NS_ASSUME_NONNULL_END
