//
//  FileManager.m
//  NetWork
//
//  Created by zjs on 2026/2/9.
//

#import "FileManager.h"

@implementation FileManager
+(instancetype)sharedManager
{
    static FileManager *instance=nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance=[[FileManager alloc]init];
    });
    return instance;
}
#pragma mark- --------
#pragma mark   - 私有方法
-(NSString*)baseDirectoryPath
{
    NSArray *path=NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    return [path firstObject];
}
-(NSString *)resolvePath:(nullable NSString *)path
{
    if (path==nil ||path.length==0) {
        return [self baseDirectoryPath];
    }
    //绝对路径
    if ([ path hasPrefix:@"/"]) {
        return path;
    }
    //相对路径
    return [[self baseDirectoryPath]stringByAppendingPathComponent:path];
    
}
-(NSFileManager *)fileManager
{
    return [NSFileManager defaultManager];
}
#pragma mark---------
#pragma mark- 文件操作
-(BOOL)createFile:(NSString *)fileName inDirectory:(NSString *)directory WithContent:(id)content error:(NSError *__autoreleasing  _Nullable *)error
{
    if (fileName==nil ||fileName.length==0) {
        if (error) {
            *error =[NSError errorWithDomain:@"FileManagerErrorDomain" code:1001 userInfo:@{NSLocalizedDescriptionKey: @"文件名不能为空"}];
        }
        return NO;
    }
    NSString *dirPath=[self resolvePath:directory];
    NSString *filePath=[dirPath stringByAppendingPathComponent:fileName];
    //确保目录在
    BOOL isDirectory;
    if (![[self fileManager] fileExistsAtPath:dirPath isDirectory:&isDirectory]) {
        BOOL created=[[self fileManager]createDirectoryAtPath:dirPath withIntermediateDirectories:YES attributes:nil error:error];
        
        if (!created) {
            return NO;
            
        }
    }else if (!isDirectory)
    {
        if (error) {
            *error =[NSError errorWithDomain:@"FileManagerErrorDomain" code:1002 userInfo:@{NSLocalizedDescriptionKey:@"指定路径不是目录"}];
        }
        return NO;
    }
    //写入内容
    BOOL sucees=NO;
    if ([content isKindOfClass:[NSString class]]) {
        sucees=[(NSString*)content writeToFile:filePath atomically:YES];
        if (!sucees &&error) {
            *error =[NSError errorWithDomain:@"FileManagerErrorDomain" code:1003 userInfo:@{NSLocalizedDescriptionKey:@"写入文件失败"}];
        }
        
    }else
    {
        if (error) {
            *error =[NSError errorWithDomain:@"FileManagerErrorDomain" code:1004 userInfo:@{NSLocalizedDescriptionKey :@"不支持的类型"}];
        }
        return NO;
    }
    return sucees;
    
}
@end
