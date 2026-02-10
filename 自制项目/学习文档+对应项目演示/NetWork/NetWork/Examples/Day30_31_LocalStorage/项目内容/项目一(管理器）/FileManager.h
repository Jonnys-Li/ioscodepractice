//
//  FileManager.h
//  NetWork
//
//  Created by zjs on 2026/2/9.
//
/*
 - 实现一个文件管理器，支持文件的创建、读取、删除和目录管理；
 */

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface FileManager : NSObject
+(instancetype)sharedManager;
#pragma  mark-文件操作
/*
 创建文件
 @param fileName 文件名
 @param directory 目录路径（相对或者绝对路径，nil表示Document目录）
 @param content 文件内容（NSString 或者NSData）
 @return 是否创建成功
 */
-(BOOL)createFile:(NSString*)fileName inDirectory:(nullable NSString *)directory WithContent:(id)content error:(NSError **)error;

/*
 读取文件内容
 @param fileName 文件名
 @param directory 目录路径（相对或者绝对路径，nil表示Document目录）
 @return 文件内容，失败返回nil
 */
-(nullable id)readFile:(NSString *)fileName fromDirectory:(nullable NSString *)dicrectory error:(NSError **)error;

/*
 读取文件内容为字符串
 @param fileName 文件名
 @param directory 目录路径 （相对或绝对路径，nil 表示 Documents 目录 ）
 @return 文件内容字符串 ，失败返回nil
 */
-(nullable NSData *)readFileData:(NSString *)fileName fromDirectory:(nullable NSString *)directory error:(NSError **)error;

/*
 删除文件
 @param fileName 文件名
 @param directory 目录路径
 @return 是否删除成功
 */
-(BOOL)deleteFile:(NSString *)fileName fromDirectory:(nullable NSString*)directory error:(NSError **)error;

/*
 检查文件是否存在
 @param fileName 文件名
 @param directory 目录路径
 @return 文件是否存在
 */
-(BOOL)fileExists:(NSString *)fileName inDirectory:(nullable NSString *)directory;

/*
 获取文件完整路径
 @param fileName 文件名
 @param directory 目录路径
 @return 文件的完整路径
 */
-(NSString *)fullPathForFile:(NSString *)fileName inDirectory:(nullable NSString*)directory;
#pragma mark-目录管理
/*
 创建目录
 @param directoryName 目录名
 @param paraentDirectory 父目录路径（相对或者绝对路径，nil表示Document目录）
 @return 是否创建成功
 */
-(BOOL)createDirectory:(NSString*)directoryName inParentDirectory:(nullable NSString*)parentDirectory error:(NSError **)error;
/*
 删除目录
 @param directoryName 目录名
 @param parentDirectory 父目录路径
 @return 是否删除成功
 */
-(BOOL)deleteDirectory:(NSString*)directoryName fromParentDirectory:(nullable NSString*)parentDirectory error:(NSError**)error;
/*
 列出目录内容
 @param directory 目录路径 （相对或绝对路径，nil表示Document目录）
 @return 目录内容数组 （文件名和目录名） ，失败返回nil
 */
-(nullable NSArray<NSString *>*)listContentOfDirectory:(nullable NSString *)directory error:(NSError **)error;

/*
 检查目录是否存在
 @param directory 目录路径
 @return 目录是否存在
 */
-(BOOL)directoryExists:(nullable NSString*)directory;
/*
 获取Document目录路径
 @return Document 目录的完整路径
 */
-(NSString*)documentsDirectoryPath;
/*
 获取Library目录路径
 @return Library 目录的完整路径
 */
-(NSString*)libraryDirectoryPath;

/*
 获取Cache路径
 */
-(NSString*)cachesDirectoryPath;
/*
 获取临时目录路径
 */
-(NSString*)temporaryDirectoryPath;


@end


NS_ASSUME_NONNULL_END
