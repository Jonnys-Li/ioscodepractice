//
//  FMDBDemo.m
//  NetWork - Day32-33 数据库基础示例
//

#import "FMDBDemo.h"
#import <FMDB/FMDB.h>

static NSString * const kDemoDBFileName = @"demo.sqlite";
static FMDatabase *_db = nil;

@implementation FMDBDemo

+ (NSString *)dbPath {
    NSString *docPath = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
    return [docPath stringByAppendingPathComponent:kDemoDBFileName];
}

+ (FMDatabase *)database {
    if (!_db) {
        _db = [FMDatabase databaseWithPath:[self dbPath]];
    }
    return _db;
}

+ (void)setupDatabase {
    FMDatabase *db = [self database];
    if (![db open]) {
        NSLog(@"FMDBDemo: db open failed");
        return;
    }
    NSString *sql = @"CREATE TABLE IF NOT EXISTS user (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, age INTEGER)";
    BOOL ok = [db executeUpdate:sql];
    if (!ok) {
        NSLog(@"FMDBDemo: create table failed %@", db.lastError);
    }
}

+ (BOOL)insertName:(NSString *)name age:(NSInteger)age {
    FMDatabase *db = [self database];
    if (![db open]) return NO;
    return [db executeUpdate:@"INSERT INTO user (name, age) VALUES (?, ?)", name, @(age)];
}

+ (NSArray<NSDictionary *> *)fetchAll {
    FMDatabase *db = [self database];
    if (![db open]) return @[];
    FMResultSet *rs = [db executeQuery:@"SELECT id, name, age FROM user"];
    NSMutableArray *list = [NSMutableArray array];
    while ([rs next]) {
        [list addObject:@{
            @"id": @([rs intForColumn:@"id"]),
            @"name": [rs stringForColumn:@"name"] ?: @"",
            @"age": @([rs intForColumn:@"age"])
        }];
    }
    [rs close];
    return [list copy];
}

+ (BOOL)updateName:(NSString *)name forId:(NSInteger)rowId {
    FMDatabase *db = [self database];
    if (![db open]) return NO;
    return [db executeUpdate:@"UPDATE user SET name = ? WHERE id = ?", name, @(rowId)];
}

+ (BOOL)deleteForId:(NSInteger)rowId {
    FMDatabase *db = [self database];
    if (![db open]) return NO;
    return [db executeUpdate:@"DELETE FROM user WHERE id = ?", @(rowId)];
}

+ (void)runTransactionDemo {
    FMDatabase *db = [self database];
    if (![db open]) return;
    [db beginTransaction];
    BOOL success = YES;
    @try {
        for (int i = 0; i < 10; i++) {
            BOOL ok = [db executeUpdate:@"INSERT INTO user (name, age) VALUES (?, ?)", [NSString stringWithFormat:@"batch_%d", i], @(20 + i)];
            if (!ok) {
                success = NO;
                break;
            }
        }
        if (success) {
            [db commit];
            NSLog(@"FMDBDemo transaction: commit ok");
        } else {
            [db rollback];
            NSLog(@"FMDBDemo transaction: rollback");
        }
    } @catch (NSException *e) {
        [db rollback];
        NSLog(@"FMDBDemo transaction exception: %@", e);
    }
}

@end
