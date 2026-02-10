//
//  DatabaseQueueDemo.m
//  NetWork - Day32-33 数据库基础示例
//

#import "DatabaseQueueDemo.h"
#import <FMDB/FMDB.h>

static FMDatabaseQueue *_queue = nil;

@implementation DatabaseQueueDemo

+ (NSString *)dbPath {
    NSString *docPath = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject];
    return [docPath stringByAppendingPathComponent:@"queue_demo.sqlite"];
}

+ (FMDatabaseQueue *)sharedQueue {
    if (!_queue) {
        _queue = [FMDatabaseQueue databaseQueueWithPath:[self dbPath]];
    }
    return _queue;
}

+ (void)setupAndInsertInQueue {
    [[self sharedQueue] inDatabase:^(FMDatabase *db) {
        [db executeUpdate:@"CREATE TABLE IF NOT EXISTS item (id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT)"];
        [db executeUpdate:@"INSERT INTO item (title) VALUES (?)", @"from queue"];
    }];
}

+ (void)fetchInQueueWithCompletion:(void (^)(NSArray<NSDictionary *> *))completion {
    if (!completion) return;
    [[self sharedQueue] inDatabase:^(FMDatabase *db) {
        FMResultSet *rs = [db executeQuery:@"SELECT id, title FROM item"];
        NSMutableArray *rows = [NSMutableArray array];
        while ([rs next]) {
            [rows addObject:@{
                @"id": @([rs intForColumn:@"id"]),
                @"title": [rs stringForColumn:@"title"] ?: @""
            }];
        }
        [rs close];
        dispatch_async(dispatch_get_main_queue(), ^{
            completion([rows copy]);
        });
    }];
}

@end
