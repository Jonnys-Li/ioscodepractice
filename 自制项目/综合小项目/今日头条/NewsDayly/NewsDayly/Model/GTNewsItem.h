//
//  GTNewsItem.h
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import <Foundation/Foundation.h>
typedef NS_ENUM(NSInteger,GTNewsItemCellType) {
    GTNewsItemCellTypePreference,//首页
    GTNewsItemCellTypeSameCity,//同城
    GTNewsItemCellTypeHotPoint,//热点
    GTNewsItemCellTypeSociety,//社会
    GTNewsItemCellTypeAmusement//娱乐
};
NS_ASSUME_NONNULL_BEGIN

@interface GTNewsItem : NSObject
@property(nonatomic,copy)NSString *title;//标题
@property(nonatomic,copy)NSString *authorName;//作者
@property(nonatomic,copy )NSString * thumbnail;//缩略图URL
@property(nonatomic,assign)NSInteger comments;//评论数
@property(nonatomic,assign)GTNewsItemCellType cellTp;//装cell类型

@end

NS_ASSUME_NONNULL_END
