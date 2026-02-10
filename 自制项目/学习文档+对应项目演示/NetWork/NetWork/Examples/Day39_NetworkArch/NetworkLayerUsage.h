//
//  NetworkLayerUsage.h
//  NetWork - Day39 网络层调用示例（登录、列表、用户信息）
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NetworkLayerUsage : NSObject

+ (void)callLoginWithUsername:(NSString *)username password:(NSString *)password;
+ (void)callListWithPage:(NSInteger)page;
+ (void)callUserInfo;

@end

NS_ASSUME_NONNULL_END
