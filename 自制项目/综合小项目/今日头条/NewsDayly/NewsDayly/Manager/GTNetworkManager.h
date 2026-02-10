//
//  GTNetworkManager.h
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
typedef void (^GTNetworkSuccessBlock)(NSDictionary * _Nullable responseObject);
typedef void (^GTNetworkFailureBlock)(NSError * _Nullable error);
@interface GTNetworkManager : NSObject
//装单例方法
+(instancetype)sharedManager;
/**
 获取资源首页资讯列表
 @param page 分页参数
 */
-(void)fetchNewsListDataWithPage:(NSInteger)page
success:(GTNetworkSuccessBlock)success
failure:(GTNetworkFailureBlock)failure;


-(void)fetchMockListDataWithPage:(NSInteger)page
success:(GTNetworkSuccessBlock)success
failure:(GTNetworkFailureBlock)failure;

/**
 获取 Mock 数据（用于测试）
 */
-(void)fetchMockNewsSuccess:(GTNetworkSuccessBlock)success;
@end

NS_ASSUME_NONNULL_END
