//
//  LBWContact.m
//  ContactMenu
//
//  Created by zjs on 2026/1/4.
#import "LBWContact.h"
@implementation LBWContact
+ (instancetype)contactWithDict:(NSDictionary *)dict {
    LBWContact *c = [[self alloc] init];
    // 使用 KVC 自动匹配字典的 Key 和模型的属性名
    [c setValuesForKeysWithDictionary:dict];
    return c;
}
- (void)setValue:(id)value forUndefinedKey:(NSString *)key {
    // 如果你在控制台看到这行打印，说明字典里的 Key 和属性名对不上
    NSLog(@"❌ 发现不匹配的 Key: %@", key);
}

@end
