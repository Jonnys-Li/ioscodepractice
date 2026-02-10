//
//  DBManager.h
//  Sqlite - SafeKeep 账本管理器
//  使用 FMDatabaseQueue 封装，禁止在多线程中共享 FMDatabase 实例
//

#import <Foundation/Foundation.h>

@class Bill;

NS_ASSUME_NONNULL_BEGIN

@interface DBManager : NSObject

+ (instancetype)sharedManager;

#pragma mark - CRUD

- (NSInteger)insertBillWithAmount:(double)amount
                         category:(NSString *)category
                        timestamp:(NSInteger)timestamp
                             note:(NSString *)note;

- (BOOL)deleteBillWithId:(NSInteger)billId;

- (BOOL)updateBillWithId:(NSInteger)billId
                  amount:(double)amount
                category:(NSString *)category
               timestamp:(NSInteger)timestamp
                    note:(NSString *)note;

- (nullable Bill *)billWithId:(NSInteger)billId;

- (NSArray<Bill *> *)allBills;

#pragma mark - 批量导入（事务对比）

/// 批量插入 1000 条（不开启事务），返回耗时(秒)
- (NSTimeInterval)importMassiveDataWithoutTransaction;

/// 批量插入 1000 条（开启事务），返回耗时(秒)
- (NSTimeInterval)importMassiveDataWithTransaction;

/// 批量删除所有账单，返回耗时（秒）
- (NSTimeInterval)deleteAllBillsWithTransaction;

#pragma mark - 多线程场景

/// 后台持续写入（供并发演示调用）
- (void)backgroundWriteOneBillWithCompletion:(nullable void(^)(void))completion;

@end

NS_ASSUME_NONNULL_END
