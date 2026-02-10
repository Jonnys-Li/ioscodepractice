//
//  AFNetworkingManagerUsage.m
//  NetWork - Day36 调用示例
//

#import "AFNetworkingManagerUsage.h"
#import "AFNetworkingManager.h"

@implementation AFNetworkingManagerUsage

+ (void)runGetExample {
    [[AFNetworkingManager sharedManager] setCommonHeaderValue:@"DemoApp/1.0" forKey:@"User-Agent"];
    [[AFNetworkingManager sharedManager] get:@"get"
                                 parameters:@{ @"foo": @"bar" }
                                    success:^(id responseObject) {
        NSLog(@"AFNetworkingManager GET success: %@", responseObject);
    }
                                    failure:^(NSError *error) {
        NSLog(@"AFNetworkingManager GET failure: %@", error);
    }];
}

+ (void)runPostExample {
    [[AFNetworkingManager sharedManager] post:@"post"
                                   parameters:@{ @"name": @"test" }
                                      success:^(id responseObject) {
        NSLog(@"AFNetworkingManager POST success: %@", responseObject);
    }
                                      failure:^(NSError *error) {
        NSLog(@"AFNetworkingManager POST failure: %@", error);
    }];
}

@end
