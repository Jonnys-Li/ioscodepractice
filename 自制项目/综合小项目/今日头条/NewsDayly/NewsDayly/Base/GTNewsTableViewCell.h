//
//  GTNewsTableViewCell.h
//  
//
//  Created by zjs on 2026/1/14.
//

#import <UIKit/UIKit.h>
#import "GTNewsItem.h"
NS_ASSUME_NONNULL_BEGIN

@interface GTNewsTableViewCell : UITableViewCell
//暴露方法，让Controller传递Model进来
-(void)layoutWithModel:(GTNewsItem *)model;
-(void)setupSubViews;
// 子类需要访问的属性
@property(nonatomic,strong,readonly)UILabel *titleLabel;
@property(nonatomic,strong,readonly)UIImageView *thumbnailView;
@property(nonatomic,strong,readonly)UILabel *commentLabel;
@end

NS_ASSUME_NONNULL_END
