//
//  NetWorkManager.h
//  NetworkManager
//
//  Created by zjs on 2026/1/16.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
typedef void (^SuccessBlock) (NSDictionary * result);
typedef void (^FailureBlock)  (NSError * error);
@interface NetWorkManager : NSObject
//获取一个单例方法
+(instancetype) sharedManager;
-(void)fetchDataWithUrl:(NSString *)urlStr
                success:(SuccessBlock)success
                failure:(FailureBlock)faliure;




@end

NS_ASSUME_NONNULL_END
