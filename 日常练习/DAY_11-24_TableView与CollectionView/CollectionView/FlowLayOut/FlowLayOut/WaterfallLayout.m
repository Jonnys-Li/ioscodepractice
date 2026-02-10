//
//  WaterfallLayout.m
//  FlowLayOut
//
//  Created by zjs on 2026/1/30.
//

#import "WaterfallLayout.h"

@interface WaterfallLayout ()

@property (nonatomic, strong) NSMutableArray<UICollectionViewLayoutAttributes *> *layoutAttributesArray;
@property (nonatomic, strong) NSMutableArray<NSNumber *> *columnHeights; // 每列的当前高度

@end

@implementation WaterfallLayout

- (instancetype)init {
    if (self = [super init]) {
        _layoutAttributesArray = [NSMutableArray array];
        _columnHeights = [NSMutableArray array];
    }
    return self;
}

- (void)prepareLayout {
    [super prepareLayout];
    
    // 清空之前的布局信息
    [self.layoutAttributesArray removeAllObjects];
    [self.columnHeights removeAllObjects];
    
    NSInteger numberOfColumns = [self numberOfColumns];
    CGFloat columnSpacing = [self columnSpacing];
    CGFloat rowSpacing = [self rowSpacing];
    UIEdgeInsets edgeInsets = [self edgeInsets];
    
    // 初始化每列的高度为内边距的 top
    for (NSInteger i = 0; i < numberOfColumns; i++) {
        [self.columnHeights addObject:@(edgeInsets.top)];
    }
    
    // 计算每个 item 的布局属性
    NSInteger numberOfItems = [self.collectionView numberOfItemsInSection:0];
    CGFloat itemWidth = [self itemWidth];
    
    for (NSInteger i = 0; i < numberOfItems; i++) {
        NSIndexPath *indexPath = [NSIndexPath indexPathForItem:i inSection:0];
        UICollectionViewLayoutAttributes *attributes = [UICollectionViewLayoutAttributes layoutAttributesForCellWithIndexPath:indexPath];
        
        // 获取 item 的高度
        CGFloat itemHeight = [self.delegate waterfallLayout:self heightForItemAtIndexPath:indexPath];
        
        // 找到最短的列
        NSInteger shortestColumnIndex = [self shortestColumnIndex];
        CGFloat shortestColumnHeight = [self.columnHeights[shortestColumnIndex] doubleValue];
        
        // 计算 item 的 frame
        CGFloat x = edgeInsets.left + shortestColumnIndex * (itemWidth + columnSpacing);
        CGFloat y = shortestColumnHeight;
        
        attributes.frame = CGRectMake(x, y, itemWidth, itemHeight);
        
        // 更新该列的高度
        self.columnHeights[shortestColumnIndex] = @(shortestColumnHeight + itemHeight + rowSpacing);
        
        [self.layoutAttributesArray addObject:attributes];
    }
}

- (NSArray<UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect {
    NSMutableArray<UICollectionViewLayoutAttributes *> *visibleAttributes = [NSMutableArray array];
    
    for (UICollectionViewLayoutAttributes *attributes in self.layoutAttributesArray) {
        if (CGRectIntersectsRect(attributes.frame, rect)) {
            [visibleAttributes addObject:attributes];
        }
    }
    
    return visibleAttributes;
}

- (UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.item < self.layoutAttributesArray.count) {
        return self.layoutAttributesArray[indexPath.item];
    }
    return nil;
}

- (CGSize)collectionViewContentSize {
    if (self.columnHeights.count == 0) {
        return CGSizeZero;
    }
    
    // 找到最高的列
    CGFloat maxHeight = 0;
    for (NSNumber *height in self.columnHeights) {
        if (height.doubleValue > maxHeight) {
            maxHeight = height.doubleValue;
        }
    }
    
    UIEdgeInsets edgeInsets = [self edgeInsets];
    return CGSizeMake(self.collectionView.bounds.size.width, maxHeight - [self rowSpacing] + edgeInsets.bottom);
}

- (BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds {
    return !CGSizeEqualToSize(newBounds.size, self.collectionView.bounds.size);
}

#pragma mark - Helper Methods

- (NSInteger)numberOfColumns {
    if ([self.delegate respondsToSelector:@selector(numberOfColumnsInWaterfallLayout:)]) {
        return [self.delegate numberOfColumnsInWaterfallLayout:self];
    }
    return 2; // 默认 2 列
}

- (CGFloat)columnSpacing {
    if ([self.delegate respondsToSelector:@selector(columnSpacingInWaterfallLayout:)]) {
        return [self.delegate columnSpacingInWaterfallLayout:self];
    }
    return 10.0; // 默认 10
}

- (CGFloat)rowSpacing {
    if ([self.delegate respondsToSelector:@selector(rowSpacingInWaterfallLayout:)]) {
        return [self.delegate rowSpacingInWaterfallLayout:self];
    }
    return 10.0; // 默认 10
}

- (UIEdgeInsets)edgeInsets {
    if ([self.delegate respondsToSelector:@selector(edgeInsetsInWaterfallLayout:)]) {
        return [self.delegate edgeInsetsInWaterfallLayout:self];
    }
    return UIEdgeInsetsMake(10, 10, 10, 10); // 默认内边距
}

- (CGFloat)itemWidth {
    NSInteger numberOfColumns = [self numberOfColumns];
    CGFloat columnSpacing = [self columnSpacing];
    UIEdgeInsets edgeInsets = [self edgeInsets];
    
    CGFloat totalSpacing = edgeInsets.left + edgeInsets.right + (numberOfColumns - 1) * columnSpacing;
    CGFloat availableWidth = self.collectionView.bounds.size.width - totalSpacing;
    
    return floor(availableWidth / numberOfColumns);
}

- (NSInteger)shortestColumnIndex {
    NSInteger shortestIndex = 0;
    CGFloat shortestHeight = [self.columnHeights[0] doubleValue];
    
    for (NSInteger i = 1; i < self.columnHeights.count; i++) {
        CGFloat height = [self.columnHeights[i] doubleValue];
        if (height < shortestHeight) {
            shortestHeight = height;
            shortestIndex = i;
        }
    }
    
    return shortestIndex;
}

@end
