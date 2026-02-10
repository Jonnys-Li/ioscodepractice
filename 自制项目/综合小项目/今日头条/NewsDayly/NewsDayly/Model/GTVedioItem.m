//
//  GTVedioItem.m
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import "GTVedioItem.h"
#import <YYModel/YYModel.h>
@implementation GTVedioItem

+(NSDictionary *)modelCustomPropertyMapper{
    return @{
        @"title":@"name",
        @"cover":@"cover_url",
        @"url":@"video_url"
    };
}
@end
