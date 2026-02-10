//
//  LBWSubTagModel.h
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWSubTagModel : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *hint;
@property (nonatomic, copy) NSString *image_url; // 统一用字符串
@property (nonatomic, strong) NSArray *images; // 知乎日报的 images 数组
+ (NSDictionary *)mj_replacedKeyFromPropertyName;
@end

NS_ASSUME_NONNULL_END
