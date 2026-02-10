//
//  FMDBDemo.h
//  NetWork - Day32-33 数据库基础示例
//  FMDB 建表、增删改查、事务
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface FMDBDemo : NSObject

/// 使用默认路径创建并打开数据库，建表（若不存在）
+ (void)setupDatabase;

/// 插入一条记录
+ (BOOL)insertName:(NSString *)name age:(NSInteger)age;

/// 查询所有记录
+ (NSArray<NSDictionary *> *)fetchAll;

/// 更新指定 id 的 name
+ (BOOL)updateName:(NSString *)name forId:(NSInteger)rowId;

/// 删除指定 id
+ (BOOL)deleteForId:(NSInteger)rowId;

/// 事务示例：批量插入，失败则回滚
+ (void)runTransactionDemo;

@end

NS_ASSUME_NONNULL_END
