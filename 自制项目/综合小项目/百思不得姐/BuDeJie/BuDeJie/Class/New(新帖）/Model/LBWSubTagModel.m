//
//  LBWSubTagModel.m
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import "LBWSubTagModel.h"

@implementation LBWSubTagModel
+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{
        @"title" : @"title",       // 标题
        @"hint"  : @"hint",   // 知乎日报的 ga_prefix 作为提示信息
    };
}

// 处理 images 数组，取第一个元素作为 image_url
- (void)mj_keyValuesDidFinishConvertingToObject {
    // 如果 images 数组存在且有值，取第一个作为 image_url
    if (self.images && [self.images isKindOfClass:[NSArray class]] && self.images.count > 0) {
        id firstImage = self.images[0];
        if ([firstImage isKindOfClass:[NSString class]]) {
            self.image_url = firstImage;
        }
    }
}
@end
