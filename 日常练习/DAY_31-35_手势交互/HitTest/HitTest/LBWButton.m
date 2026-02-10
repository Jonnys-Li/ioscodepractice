//
//  LBWButton.m
//  HitTest
//
//  Created by zjs on 2026/2/2.
//

#import "LBWButton.h"

@implementation LBWButton
-(instancetype)initWithFrame:(CGRect)frame
{
    self=[super initWithFrame:frame];
    if (self) {
        _touchExInsets =UIEdgeInsetsMake(-20, -20, -20, -20);//默认向四周扩大20
    }
    return self;
}
-(BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event
{
    //获取当前的bounds
    CGRect bounds=self.bounds;
    //根据insets扩大矩形（负值代表向外扩张）
    CGRect largerArea =UIEdgeInsetsInsetRect(bounds, self.touchExInsets);
    //判断点击的点是否在扩大后的范围里
    return CGRectContainsPoint(largerArea, point);
}

@end
