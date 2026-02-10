//
//  DBManager.m
//  Sqlite - SafeKeep 账本管理器
//

#import "DBManager.h"
#import "Bill.h"
#import <FMDB/FMDB.h>
#import <QuartzCore/QuartzCore.h>

static NSString * const kTableName = @"t_bill";
static const NSInteger kMassiveCount = 1000;

@interface DBManager ()
@property (nonatomic, strong) FMDatabaseQueue *dbQueue;
@end

@implementation DBManager

+ (instancetype)sharedManager {
    static DBManager *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DBManager alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        NSString *docPath = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject;
        NSString *dbPath = [docPath stringByAppendingPathComponent:@"safekeep.db"];
        _dbQueue = [FMDatabaseQueue databaseQueueWithPath:dbPath];
        [self createTableIfNeeded];
    }
    return self;
}

- (void)createTableIfNeeded {
    [_dbQueue inDatabase:^(FMDatabase *db) {
        NSString *sql = @"CREATE TABLE IF NOT EXISTS t_bill ("
                        @"id INTEGER PRIMARY KEY AUTOINCREMENT, "
                        @"amount REAL NOT NULL, "
                        @"category TEXT, "
                        @"timestamp INTEGER NOT NULL, "
                        @"note TEXT)";
        [db executeUpdate:sql];
    }];
}

#pragma mark - CRUD

- (NSInteger)insertBillWithAmount:(double)amount
                         category:(NSString *)category
                        timestamp:(NSInteger)timestamp
                             note:(NSString *)note {
    __block NSInteger lastId = 0;
    [_dbQueue inDatabase:^(FMDatabase *db) {
        BOOL ok = [db executeUpdate:@"INSERT INTO t_bill (amount, category, timestamp, note) VALUES (?, ?, ?, ?)",
                   @(amount), category ?: @"", @(timestamp), note ?: @""];
        if (ok) {
            lastId = (NSInteger)[db lastInsertRowId];
        }
    }];
    return lastId;
}

- (BOOL)deleteBillWithId:(NSInteger)billId {
    __block BOOL result = NO;
    [_dbQueue inDatabase:^(FMDatabase *db) {
        result = [db executeUpdate:@"DELETE FROM t_bill WHERE id = ?", @(billId)];
    }];
    return result;
}

- (BOOL)updateBillWithId:(NSInteger)billId
                  amount:(double)amount
                category:(NSString *)category
               timestamp:(NSInteger)timestamp
                    note:(NSString *)note {
    __block BOOL result = NO;
    [_dbQueue inDatabase:^(FMDatabase *db) {
        result = [db executeUpdate:@"UPDATE t_bill SET amount = ?, category = ?, timestamp = ?, note = ? WHERE id = ?",
                  @(amount), category ?: @"", @(timestamp), note ?: @"", @(billId)];
    }];
    return result;
}

- (Bill *)billWithId:(NSInteger)billId {
    __block Bill *bill = nil;
    [_dbQueue inDatabase:^(FMDatabase *db) {
        FMResultSet *rs = [db executeQuery:@"SELECT id, amount, category, timestamp, note FROM t_bill WHERE id = ?", @(billId)];
        if ([rs next]) {
            bill = [self billFromResultSet:rs];
        }
        [rs close];
    }];
    return bill;
}

- (NSArray<Bill *> *)allBills {
    __block NSMutableArray<Bill *> *list = [NSMutableArray array];
    [_dbQueue inDatabase:^(FMDatabase *db) {
        FMResultSet *rs = [db executeQuery:@"SELECT id, amount, category, timestamp, note FROM t_bill ORDER BY timestamp DESC"];
        while ([rs next]) {
            [list addObject:[self billFromResultSet:rs]];
        }
        [rs close];
    }];
    return [list copy];
}

- (Bill *)billFromResultSet:(FMResultSet *)rs {
    NSInteger bid = [rs longLongIntForColumn:@"id"];
    double amount = [rs doubleForColumn:@"amount"];
    NSString *category = [rs stringForColumn:@"category"] ?: @"";
    NSInteger timestamp = (NSInteger)[rs longLongIntForColumn:@"timestamp"];
    NSString *note = [rs stringForColumn:@"note"] ?: @"";
    return [[Bill alloc] initWithId:bid amount:amount category:category timestamp:timestamp note:note];
}

#pragma mark - 批量导入（事务对比）

- (NSTimeInterval)importMassiveDataWithoutTransaction {
    NSInteger ts = (NSInteger)[[NSDate date] timeIntervalSince1970];
    NSArray *categories = @[@"餐饮", @"交通", @"购物", @"娱乐", @"医疗"];
    NSTimeInterval start = CACurrentMediaTime();
    [_dbQueue inDatabase:^(FMDatabase *db) {
        for (NSInteger i = 0; i < kMassiveCount; i++) {
            NSString *cat = categories[i % categories.count];
            [db executeUpdate:@"INSERT INTO t_bill (amount, category, timestamp, note) VALUES (?, ?, ?, ?)",
             @(10.0 + (i % 100)), cat, @(ts + i), [NSString stringWithFormat:@"批量无事务 %ld", (long)i]];
        }
    }];
    NSTimeInterval elapsed = CACurrentMediaTime() - start;
    return elapsed;
}

- (NSTimeInterval)importMassiveDataWithTransaction {
    NSInteger ts = (NSInteger)[[NSDate date] timeIntervalSince1970];
    NSArray *categories = @[@"餐饮", @"交通", @"购物", @"娱乐", @"医疗"];
    NSTimeInterval start = CACurrentMediaTime();
    [_dbQueue inTransaction:^(FMDatabase *db, BOOL *rollback) {
        for (NSInteger i = 0; i < kMassiveCount; i++) {
            NSString *cat = categories[i % categories.count];
            [db executeUpdate:@"INSERT INTO t_bill (amount, category, timestamp, note) VALUES (?, ?, ?, ?)",
             @(10.0 + (i % 100)), cat, @(ts + i), [NSString stringWithFormat:@"批量有事务 %ld", (long)i]];
        }
    }];
    NSTimeInterval elapsed = CACurrentMediaTime() - start;
    return elapsed;
}


/// 批量删除所有账单，返回耗时（秒）
- (NSTimeInterval)deleteAllBillsWithTransaction {
    // 1. 记录开始时间
    NSTimeInterval start = CACurrentMediaTime();
    
    // 2. 使用 FMDatabaseQueue 保证线程安全
    [self.dbQueue inDatabase:^(FMDatabase *db) {
        // 开启事务
        [db beginTransaction];
        
        // 方式 A：如果你想测试事务性能，可以先查出所有 ID，然后循环删除
        // 方式 B：如果你只是想清空，直接执行下面这一行
        BOOL success = [db executeUpdate:@"DELETE FROM t_bill"];
        
        if (!success) {
            NSLog(@"删除失败: %@", [db lastErrorMessage]);
            [db rollback]; // 失败则回滚
        } else {
            [db commit];   // 提交事务
            NSLog(@"✅ 成功删除所有账单");
        }
    }];
    
    // 3. 计算并返回耗时
    NSTimeInterval elapsed = CACurrentMediaTime() - start;
    return elapsed;
}

#pragma mark - 多线程：后台写

- (void)backgroundWriteOneBillWithCompletion:(void (^)(void))completion {
    [_dbQueue inDatabase:^(FMDatabase *db) {
        NSInteger ts = (NSInteger)[[NSDate date] timeIntervalSince1970];
        NSArray *cats = @[@"下载数据A", @"下载数据B", @"下载数据C"];
        NSString *cat = cats[arc4random_uniform((uint32_t)cats.count)];
        [db executeUpdate:@"INSERT INTO t_bill (amount, category, timestamp, note) VALUES (?, ?, ?, ?)",
         @(arc4random_uniform(500) / 10.0), cat, @(ts), @"后台模拟写入"];
        if (completion) {
            dispatch_async(dispatch_get_main_queue(), completion);
        }
    }];
}

@end
