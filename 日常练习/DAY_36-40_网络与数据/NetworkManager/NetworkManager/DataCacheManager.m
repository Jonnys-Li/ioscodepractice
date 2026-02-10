//
//  DataCacheManager.m
//  NetworkManager
//
//  Created by zjs on 2026/1/16.
//
/**
 ### 题目：实现一个简单的数据缓存管理器（DataCacheManager）
 **要求：**
 1. 使用单例模式设计（可以使用 dispatch_once）
 2. 实现一个 Block 回调方法，用于异步获取缓存数据
 3. 使用分类（Category）为 NSString 添加一个方法，用于生成缓存 key
 4. 使用 AutoreleasePool 优化内存，处理大量数据的场景
 5. 实现基本的缓存方法：存储、获取、清除
 6. 在 Block 中避免循环引用
 
 */

#import "DataCacheManager.h"
#import "NSString+Cachekey.h"

@interface DataCacheManager()
@property(nonatomic,strong)NSCache *memCache;
@property(nonatomic,strong)dispatch_queue_t cacheQue;


@end
@implementation DataCacheManager
//设计一个单例模式
+(instancetype)CacheManager{
    static DataCacheManager *instance=nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance=[[DataCacheManager alloc]init];
    });
    return instance;
    
}
-(instancetype)init
{
    self=[super init];
    if (self) {
        _memCache=[[NSCache alloc]init];
        _memCache.countLimit=100;
        _cacheQue=dispatch_queue_create("com.cache.manager.queue", DISPATCH_QUEUE_CONCURRENT);
        
    }
    return self;
}


//数据存储
-(void)StoreData:(id)data forKey:(NSString *)key{
    if (!data||!key) {
        return;
    }
    NSString *cacheKey=[ key  ];
    
    
}
-(void)fetchDataWithString:(NSString *)dataStr
                didgetdata:(GetCacheData)didgetdata{
    NSString *cacheKey=@"";
    
    //避免循环引用
    __weak typeof(self)weakSelf=self;
    dispatch_async(_cacheQue, ^{
            // 模拟耗时读取
            id data = [weakSelf.memCache objectForKey:cacheKey];
            
            // 回到主线程回调
            dispatch_async(dispatch_get_main_queue(), ^{
                didgetdata(data);
            });
        });
    }
-(void)releaseData{
    [self.memCache removeAllObjects];
}

@end
