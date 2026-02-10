//
//  LBWCollectionViewCustomLayOut.h
//  CaiPiao
//
//  Created by zjs on 2026/1/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN



@protocol LBWWaterfallLayoutDelegate <NSObject>

//必须实现：根据宽度计算高度
-(CGFloat)waterfallLayout :(id)layout heightForItemIndex:(NSInteger)index itemWidth:(CGFloat)itemWidth;

@end

@interface LBWCollectionViewCustomLayOut : UICollectionViewLayout
@property(nonatomic ,weak)id<LBWWaterfallLayoutDelegate> delegate;
@property (nonatomic ,assign)NSInteger columnCount;//列数
@end

NS_ASSUME_NONNULL_END
