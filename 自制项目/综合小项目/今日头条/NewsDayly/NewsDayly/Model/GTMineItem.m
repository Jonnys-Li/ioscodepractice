//
//  GTMineItem.m
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import "GTMineItem.h"

@implementation GTMineItem
+(NSDictionary *)modelCustomPropertyMapper{
    return @{
        @"Myname":@"name",
        @"age":@"age",
        @"birthDay":@"birthDay",
        @"profile":@"profile",
        @"picture":@"pic_url"
    };
}


@end
