//
//  GTMineItem.h
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface GTMineItem : NSObject
@property(nonatomic,copy) NSString* Myname;//个人姓名
@property(nonatomic,assign)NSInteger age;
@property(nonatomic,strong)NSDate *birthDay;
@property(nonatomic,copy)NSString * profile;//个人简介
@property (nonatomic,copy)NSString *picture;//个人头像
@end

NS_ASSUME_NONNULL_END
