//
//  LBWImageCell.h
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import <UIKit/UIKit.h>
#import "LBWModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface LBWImageCell : UICollectionViewCell
@property(nonatomic,strong)UIImageView* NetImageView;
-(void)CellWithImgModel:(LBWModel*)model;
@end

NS_ASSUME_NONNULL_END
