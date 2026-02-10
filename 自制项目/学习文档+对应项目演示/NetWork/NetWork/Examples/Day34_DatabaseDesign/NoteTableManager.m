//
//  NoteTableManager.m
//  NetWork - Day34 数据库设计与优化实践
//

#import "NoteTableManager.h"
#import <FMDB/FMDB.h>

static const NSInteger kCurrentDBVersion = 2;

@interface NoteTableManager ()
@property (nonatomic, copy) NSString *path;
@property (nonatomic, strong) FMDatabaseQueue *queue;
@property (nonatomic, assign, readwrite) NSInteger dbVersion;
@end

@implementation NoteTableManager

- (instancetype)initWithPath:(NSString *)dbPath {
    self = [super init];
    if (self) {
        _path = [dbPath copy];
        _dbVersion = 0;
    }
    return self;
}

- (BOOL)open {
    self.queue = [FMDatabaseQueue databaseQueueWithPath:self.path];
    if (!self.queue) return NO;
    __block BOOL ok = YES;
    [self.queue inDatabase:^(FMDatabase *db) {
        NSInteger version = [db intForQuery:@"PRAGMA user_version"];
        self.dbVersion = version;
        if (version == 0) {
            [self createTableV1:db];
            [db executeUpdate:@"PRAGMA user_version = 1"];
        }
        if (self.dbVersion < 2) {
            [self migrateToV2:db];
            [db executeUpdate:@"PRAGMA user_version = 2"];
        }
    }];
    return ok;
}

- (void)createTableV1:(FMDatabase *)db {
    NSString *sql = @"CREATE TABLE IF NOT EXISTS note ("
        "id INTEGER PRIMARY KEY AUTOINCREMENT, "
        "title TEXT NOT NULL, "
        "content TEXT, "
        "created_at INTEGER, "
        "updated_at INTEGER)";
    [db executeUpdate:sql];
    [db executeUpdate:@"CREATE INDEX IF NOT EXISTS idx_note_updated ON note(updated_at)"];
}

- (void)migrateToV2:(FMDatabase *)db {
    // 简单迁移：增加一列（示例）
    [db executeUpdate:@"ALTER TABLE note ADD COLUMN summary TEXT"];
}

- (BOOL)insertTitle:(NSString *)title content:(NSString *)content {
    __block BOOL ok = NO;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    [self.queue inDatabase:^(FMDatabase *db) {
        ok = [db executeUpdate:@"INSERT INTO note (title, content, created_at, updated_at) VALUES (?, ?, ?, ?)",
              title, content, @(now), @(now)];
    }];
    return ok;
}

- (NSArray<NSDictionary *> *)fetchNoteListLimit:(NSInteger)limit offset:(NSInteger)offset {
    __block NSMutableArray *list = [NSMutableArray array];
    [self.queue inDatabase:^(FMDatabase *db) {
        FMResultSet *rs = [db executeQuery:@"SELECT id, title, updated_at FROM note ORDER BY updated_at DESC LIMIT ? OFFSET ?", @(limit), @(offset)];
        while ([rs next]) {
            [list addObject:@{
                @"id": @([rs intForColumn:@"id"]),
                @"title": [rs stringForColumn:@"title"] ?: @"",
                @"updated_at": @([rs longLongIntForColumn:@"updated_at"])
            }];
        }
        [rs close];
    }];
    return [list copy];
}

- (NSDictionary *)fetchNoteById:(NSInteger)noteId {
    __block NSDictionary *row = nil;
    [self.queue inDatabase:^(FMDatabase *db) {
        FMResultSet *rs = [db executeQuery:@"SELECT id, title, content, created_at, updated_at FROM note WHERE id = ?", @(noteId)];
        if ([rs next]) {
            row = @{
                @"id": @([rs intForColumn:@"id"]),
                @"title": [rs stringForColumn:@"title"] ?: @"",
                @"content": [rs stringForColumn:@"content"] ?: @"",
                @"created_at": @([rs longLongIntForColumn:@"created_at"]),
                @"updated_at": @([rs longLongIntForColumn:@"updated_at"])
            };
        }
        [rs close];
    }];
    return row;
}

- (BOOL)updateNoteId:(NSInteger)noteId title:(NSString *)title content:(NSString *)content {
    __block BOOL ok = NO;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    [self.queue inDatabase:^(FMDatabase *db) {
        ok = [db executeUpdate:@"UPDATE note SET title = ?, content = ?, updated_at = ? WHERE id = ?", title, content, @(now), @(noteId)];
    }];
    return ok;
}

- (BOOL)deleteNoteId:(NSInteger)noteId {
    __block BOOL ok = NO;
    [self.queue inDatabase:^(FMDatabase *db) {
        ok = [db executeUpdate:@"DELETE FROM note WHERE id = ?", @(noteId)];
    }];
    return ok;
}

@end
