//
//  GTVedioCollectionViewCell.h
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import <UIKit/UIKit.h>
#import "GTVedioItem.h"
NS_ASSUME_NONNULL_BEGIN

@interface GTVedioCollectionViewCell : UICollectionViewCell
//暴露接口，让Controller传递Model进来
-(void)layoutWithModel:(GTVedioItem *)model;
@end

NS_ASSUME_NONNULL_END
