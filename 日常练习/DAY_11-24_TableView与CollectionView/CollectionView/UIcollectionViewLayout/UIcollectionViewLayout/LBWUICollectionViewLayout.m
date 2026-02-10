//
//  LBWUICollectionViewLayout.m
//  UIcollectionViewLayout
//
//  Created by zjs on 2026/1/23.
//

#import "LBWUICollectionViewLayout.h"

@implementation LBWUICollectionViewLayout
//重写一些方法，扩展功能
/*
 自定义布局需要了解的五个方法：
-(void)prepareLayout;//子类必须调super方法
 
 -(nullable NSArray<__kindof UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect;
 
 -(BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds;
 
 -(CGPoint)targetContentOffsetForProposedContentOffset:(CGPoint)proposedContentOffset withScrollingVelocity:(CGPoint)velocity;
 
 -(CGSize) collectionViewContentSize;

 
 */
//什么时候调用：collectionView第一次布局的时候，collectionView刷新的时候也会调用
//作用：计算cell的一些布局，条件：cell的位置是固定不变的时候
//-(void)prepareLayout
//{
//    [super prepareLayout];
//    NSLog(@"%s",__func__);
//}
////作用：计算collectionView的滚动范围
//-(CGSize) collectionViewContentSize
//{
//    return [super collectionViewContentSize];
//}
/*
 UICollectionViewViewLayoutAtrributes:用于确定cell的尺寸
 一个UICollectionViewViewLayoutAtrributes对象对应一个cell
 拿到UICollectionViewViewLayoutAtrributes就相当于拿到cell
 */
//作用：制定一点区域，给你这段区域里cell的尺寸
//可以一次性返回所有cell的尺寸，也可以每隔一段距离返回一次
-(nullable NSArray<__kindof UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect
{
    //1.获取当前显示的区域（bounds）
    //获取当前显示cell的布局
   NSArray *arrs=  [super layoutAttributesForElementsInRect:self.collectionView.bounds];
    for(UICollectionViewLayoutAttributes *arr in arrs)
    {
        //越靠近中心线越大，越远离中心线越小--》求cell与中心点的距离
        //2.计算中心点点距离
        CGFloat delta=fabs((arr.center.x -self.collectionView.contentOffset.x) -self.collectionView.bounds.size.width *0.5);
        //3.计算比例
        CGFloat scale=1- delta /(self.collectionView.bounds.size.width *0.5)*0.25;
        arr.transform=CGAffineTransformMakeScale(scale, scale);
    }
   
    return arrs;
}
//Invalidate：刷新
//作用：在滚动CollectionView的时候是否允许刷新布局
-(BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds
{
    return YES;
}
//什么时候调用？
//作用：确定最终的偏移量（只有用户手指松开的时候才会调用）
//定位效果：距离中心点越近，这个cell最终展示到中心点
-(CGPoint)targetContentOffsetForProposedContentOffset:(CGPoint)proposedContentOffset withScrollingVelocity:(CGPoint)velocity
{
    //最终偏移量=手指离开时的偏移量？ 慢慢滚的时候：快速滚的时候
    //0.获取最终显示的区域--》用最终的偏移量
    CGPoint targetP=[super targetContentOffsetForProposedContentOffset:proposedContentOffset withScrollingVelocity:velocity];
    CGRect targetRect=CGRectMake(targetP.x, 0, self.collectionView.bounds.size.width, MAXFLOAT);
    //1.获取最终显示的cell
   NSArray *arrs= [super layoutAttributesForElementsInRect:targetRect];
    CGFloat minDelta=MAXFLOAT;
    for(UICollectionViewLayoutAttributes *arr in arrs)
    {
      //获取距离中心点点距离
        CGFloat delta=(arr.center.x -self.collectionView.contentOffset.x) -self.collectionView.bounds.size.width *0.5;
        if(fabs(delta)<fabs(minDelta))
        {
            minDelta =delta;
        }
    }
    targetP.x +=minDelta;
    if(targetP.x <0)
        targetP.x=0;
    
    return targetP;
}
@end
