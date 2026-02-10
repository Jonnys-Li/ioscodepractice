//
//  DataCacheManager.h
//  NetworkManager
//
//  Created by zjs on 2026/1/16.
//

#import <Foundation/Foundation.h>
typedef void (^GetCacheData)(NSString *_Nullable cacheData);
NS_ASSUME_NONNULL_BEGIN

@interface DataCacheManager : NSObject
+(instancetype)CacheManager;
-(void)fetchDataWithString:(NSString *)key
                didgetdata:(GetCacheData)didgetdata;
-(void)StoreData:(id)data forKey:(NSString *)key;
-(void)releaseData;
@end

NS_ASSUME_NONNULL_END
