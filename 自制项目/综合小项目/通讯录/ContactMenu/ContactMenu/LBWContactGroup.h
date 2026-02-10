//
//  LBWContactGroup.h
//  ContactMenu
//
//  Created by zjs on 2026/1/4.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWContactGroup : NSObject
@property(nonatomic,copy)NSString *title;//A,B,C
@property(nonatomic,strong)NSArray *contacts;//LBWContact object
@end

NS_ASSUME_NONNULL_END
