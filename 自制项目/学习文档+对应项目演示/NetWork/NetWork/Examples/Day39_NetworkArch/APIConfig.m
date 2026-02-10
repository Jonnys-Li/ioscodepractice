//
//  APIConfig.m
//  NetWork - Day39 网络层架构
//

#import "APIConfig.h"

@implementation APIConfig

+ (NSString *)pathLogin { return @"post"; }
+ (NSString *)methodLogin { return @"POST"; }

+ (NSString *)pathList { return @"get"; }
+ (NSString *)methodList { return @"GET"; }

+ (NSString *)pathUserInfo { return @"get"; }
+ (NSString *)methodUserInfo { return @"GET"; }

@end
