//
//  LBWUICollectionViewCell.h
//  UIcollectionViewLayout
//
//  Created by zjs on 2026/1/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWUICollectionViewCell : UICollectionViewCell
// 声明一个方法用来更新图片数据
- (void)updateCellWithImageName:(NSString *)imageName;
@end

NS_ASSUME_NONNULL_END
