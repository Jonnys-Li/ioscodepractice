//
//  LBWContact.h
//  ContactMenu
//
//  Created by zjs on 2026/1/4.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWContact : NSObject
@property(nonatomic,copy)NSString *name;
@property(nonatomic,copy)NSString *phoneNumber;

+ (instancetype)contactWithDict:(NSDictionary *)dict;

@end

NS_ASSUME_NONNULL_END
