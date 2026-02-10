//
//  WaterfallLayout.h
//  FlowLayOut
//
//  Created by zjs on 2026/1/30.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol WaterfallLayoutDelegate <NSObject>

@required
// 返回每个 item 的高度
- (CGFloat)waterfallLayout:(UICollectionViewLayout *)layout heightForItemAtIndexPath:(NSIndexPath *)indexPath;

@optional
// 列数，默认为 2
- (NSInteger)numberOfColumnsInWaterfallLayout:(UICollectionViewLayout *)layout;
// 列间距，默认为 10
- (CGFloat)columnSpacingInWaterfallLayout:(UICollectionViewLayout *)layout;
// 行间距，默认为 10
- (CGFloat)rowSpacingInWaterfallLayout:(UICollectionViewLayout *)layout;
// 内边距，默认为 UIEdgeInsetsZero
- (UIEdgeInsets)edgeInsetsInWaterfallLayout:(UICollectionViewLayout *)layout;

@end

@interface WaterfallLayout : UICollectionViewLayout

@property (nonatomic, weak) id<WaterfallLayoutDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
