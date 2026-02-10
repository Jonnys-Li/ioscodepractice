//
//  NoteTableManager.h
//  NetWork - Day34 数据库设计与优化实践
//  笔记表：主键、索引、简单迁移
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NoteTableManager : NSObject

@property (nonatomic, assign, readonly) NSInteger dbVersion;

/// 初始化：打开/创建 DB，建表，执行迁移
- (instancetype)initWithPath:(NSString *)dbPath;
- (BOOL)open;

/// 插入笔记（只写必要列）
- (BOOL)insertTitle:(NSString *)title content:(NSString *)content;

/// 按需查询：只取 id, title, updated_at（避免 SELECT *）
- (NSArray<NSDictionary *> *)fetchNoteListLimit:(NSInteger)limit offset:(NSInteger)offset;

/// 按 id 查单条（主键查询，走索引）
- (NSDictionary * _Nullable)fetchNoteById:(NSInteger)noteId;

/// 更新
- (BOOL)updateNoteId:(NSInteger)noteId title:(NSString *)title content:(NSString *)content;

/// 删除
- (BOOL)deleteNoteId:(NSInteger)noteId;

@end

NS_ASSUME_NONNULL_END
