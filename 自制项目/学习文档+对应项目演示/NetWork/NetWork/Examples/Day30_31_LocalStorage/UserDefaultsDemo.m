//
//  UserDefaultsDemo.m
//  NetWork - Day30-31 本地存储示例
//

#import "UserDefaultsDemo.h"

static NSString * const kLastThemeKey = @"last_theme";

@implementation UserDefaultsDemo

+ (NSUserDefaults *)defaults {
    return [NSUserDefaults standardUserDefaults];
}

+ (void)saveLastTheme:(NSString *)theme {
    [[self defaults] setObject:theme forKey:kLastThemeKey];
}

+ (NSString *)lastTheme {
    return [[self defaults] stringForKey:kLastThemeKey];
}

+ (void)setOn:(BOOL)on forKey:(NSString *)key {
    [[self defaults] setBool:on forKey:key];
}

+ (BOOL)isOnForKey:(NSString *)key {
    return [[self defaults] boolForKey:key];
}

+ (void)runDemo {
    [self saveLastTheme:@"dark"];
    NSLog(@"UserDefaults lastTheme: %@", [self lastTheme]);

    [self setOn:YES forKey:@"notifications_enabled"];
    NSLog(@"UserDefaults notifications_enabled: %d", [self isOnForKey:@"notifications_enabled"]);
}

@end
