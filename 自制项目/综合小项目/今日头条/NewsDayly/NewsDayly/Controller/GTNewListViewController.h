//
//  ViewController.h
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"
#import "GTNewsItem.h"

@interface GTNewListViewController : BaseViewController
@property(nonatomic,copy)NSString *channelName;
@property(nonatomic,assign)GTNewsItemCellType cellType; // 当前页面的 cell 类型

@end

