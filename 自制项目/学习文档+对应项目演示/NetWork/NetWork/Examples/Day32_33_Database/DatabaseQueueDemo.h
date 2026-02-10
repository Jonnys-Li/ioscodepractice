//
//  DatabaseQueueDemo.h
//  NetWork - Day32-33 数据库基础示例
//  FMDatabaseQueue 线程安全使用
//

#import <Foundation/Foundation.h>

@class FMDatabaseQueue;

NS_ASSUME_NONNULL_BEGIN

@interface DatabaseQueueDemo : NSObject

/// 获取共享的 Queue（路径与 FMDBDemo 不同，避免冲突）
+ (FMDatabaseQueue *)sharedQueue;

/// 在队列中执行：建表并插入一条
+ (void)setupAndInsertInQueue;

/// 在队列中查询并回调（可在主线程拿结果更新 UI）
+ (void)fetchInQueueWithCompletion:(void (^)(NSArray<NSDictionary *> *rows))completion;

@end

NS_ASSUME_NONNULL_END
