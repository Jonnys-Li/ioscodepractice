//
//  HeightCache.h
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN

@interface HeightCache : NSObject
-(void) chacheHeight :(CGFloat)height forIndexPath:(NSIndexPath *)indexPath;
-(CGFloat)heightForIndexPath:(NSIndexPath *)indexPath;
-(void)invalidateCahce;
-(void)invalidateCahceForIndexPath:(NSIndexPath *)indexPath;
@end

NS_ASSUME_NONNULL_END
