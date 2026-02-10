//
//  GTNewsItem.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "GTNewsItem.h"
#import <YYModel/YYModel.h>
@implementation GTNewsItem
+(NSDictionary *)modelCustomPropertyMapper{
    return @{
        @"authorName":@"source",
        @"thumbnail":@"pic_url"
    };
}
@end
