//
//  TableViewNewsDetailViewController.h
//  NewsDayly
//
//  Created by zjs on 2026/1/16.
//

#import "BaseViewController.h"
#import "GTNewsItem.h"
NS_ASSUME_NONNULL_BEGIN

@interface TableViewNewsDetailViewController : BaseViewController
-(instancetype)initWithItem:(GTNewsItem *)model;
@end

NS_ASSUME_NONNULL_END
