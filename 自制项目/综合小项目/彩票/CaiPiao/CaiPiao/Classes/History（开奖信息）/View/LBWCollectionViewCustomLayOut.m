//
//  LBWCollectionViewCustomLayOut.m
//  CaiPiao
//
//  Created by zjs on 2026/1/23.
//

#import "LBWCollectionViewCustomLayOut.h"
@interface LBWCollectionViewCustomLayOut()
@property(nonatomic,strong)NSMutableArray *attrsArray; //存放cell到布局属性
@property (nonatomic ,strong) NSMutableArray *columnHeights;//存放每一列的高度
@end



@implementation LBWCollectionViewCustomLayOut
//1.准备布局，计算所有cell的frame

-(void)prepareLayout{
    [super prepareLayout];
    self.attrsArray =[NSMutableArray array];
    self.columnHeights=[NSMutableArray arrayWithCapacity:self.columnCount];
    //初始化每一列的高度
    for (int i=0; i<self.columnCount; i++) {
        [self.columnHeights addObject:@(10)];
    }
    
    
    NSInteger count=[self.collectionView numberOfItemsInSection:0];
    for (int i=0; i<count; i++) {
        NSIndexPath *indexPath=[NSIndexPath indexPathForItem:i inSection:0];
        
        
        //计算布局属性
        UICollectionViewLayoutAttributes *attrs=[self layoutAttributesForItemAtIndexPath:indexPath];
        [self.attrsArray addObject:attrs];
    }
    
}
    
    //2.具体计算每个cell在哪里
-(UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath
{
    UICollectionViewLayoutAttributes *attrs=[UICollectionViewLayoutAttributes layoutAttributesForCellWithIndexPath:indexPath];
    CGFloat colletionViewW=self.collectionView.frame.size.width;
    CGFloat width=(colletionViewW -30)/2;
    
    
    
    
    
    //询问代理获取高度
    CGFloat height = 0;
    if (self.delegate && [self.delegate respondsToSelector:@selector(waterfallLayout:heightForItemIndex:itemWidth:)]) {
        height = [self.delegate waterfallLayout:self heightForItemIndex:indexPath.item itemWidth:width];
    }
    //寻找最短的那一列
    NSInteger destColumn=0;
//    CGFloat minColumn=0;
    CGFloat minColumnHeight=[self.columnHeights[0] doubleValue];
    for (int i=1; i<self.columnCount; i++) {
        CGFloat columnHeight=[self.columnHeights[i] doubleValue];
        if (minColumnHeight >columnHeight) {
            minColumnHeight =columnHeight;
            destColumn=i;
        }
    }
    
    //计算坐标
    
    CGFloat x=10 +destColumn *(width +10);
    CGFloat y=minColumnHeight +10;
    attrs.frame=CGRectMake(x, y, width, height);
    
    //更新这一列的高度
    self.columnHeights[destColumn]=@(CGRectGetMaxY(attrs.frame));
    return attrs;
    
    
    
    
    
}
//3.返回可见范围内的属性
-(NSArray<UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect{
    return self.attrsArray;
}
//4.设置返回滚动的范围
-(CGSize)collectionViewContentSize
{
    CGFloat maxColumnHeight=[self.columnHeights[0] doubleValue];
    
    for (int i=1; i<self.columnCount; i++) {
        CGFloat columnHeight=[self.columnHeights[i] doubleValue];
        if (maxColumnHeight <columnHeight) {
            maxColumnHeight=columnHeight;
        }
        
    }
    CGSize contentSize = CGSizeMake(self.collectionView.frame.size.width, maxColumnHeight + 10);
    return contentSize;

}




@end
