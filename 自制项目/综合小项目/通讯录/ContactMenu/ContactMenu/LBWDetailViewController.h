//
//  LBWDetailViewController.h
//  ContactMenu
//
//  Created by zjs on 2026/1/4.
//

#import <UIKit/UIKit.h>
#import "LBWContact.h"
NS_ASSUME_NONNULL_BEGIN

@interface LBWDetailViewController : UIViewController
// 接收从列表页传过来的联系人模型
@property (nonatomic, strong) LBWContact *contact;
@end

NS_ASSUME_NONNULL_END
