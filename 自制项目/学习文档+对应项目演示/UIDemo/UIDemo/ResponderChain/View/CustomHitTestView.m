//
//  CustomHitTestView.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//

#import "CustomHitTestView.h"

@implementation CustomHitTestView
-(instancetype)initWithFrame:(CGRect)frame{
    if (self=[super initWithFrame:frame]) {
        self.hitTestExpansion=20;
    }
    return self;
}

-(UIView*)hitTest:(CGPoint)point withEvent:(UIEvent *)event
{
    //点击扩大区域
    CGRect expandedBounds=CGRectInset(self.bounds, -self.hitTestExpansion, -self.hitTestExpansion);
    
    //判断点是否在扩大后的区域内
    if (CGRectContainsPoint(expandedBounds, point)) {
        //先检查视图
        for (UIView *subView in [self.subviews reverseObjectEnumerator]) {
            CGPoint convertedPoint =[self convertPoint:point toView:subView];
            UIView *hitView=[subView hitTest:convertedPoint withEvent:event];
            if (hitView) {
                return hitView;
            }
        }
        //如果子视图没有响应，就返回自己
        return self;
    }
    //点不在扩大后的区域里，返回nil
    return nil;
    
    
}
-(BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event{
    //点击扩大区域
    CGRect expandedBounds=CGRectInset(self.bounds, -self.hitTestExpansion, -self.hitTestExpansion);
    return CGRectContainsPoint(expandedBounds, point);
}


@end
