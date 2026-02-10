//
//  LBWCover.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWCover.h"

@implementation LBWCover
+(void)show
{
    //1.创建蒙版
    LBWCover *cover=[[self alloc]init];
    //2.添加蒙版
    //蒙版添加到哪里？->添加到window上面
    
    //获取当前窗口
    UIWindow *window=nil;
    for (UIWindowScene *scene in[UIApplication sharedApplication].connectedScenes) {
        if (scene.activationState==UISceneActivationStateForegroundActive) {
            window=scene.windows.firstObject;
            break;
        }
    }//一般不会no window
    if (!window) {
        window=[UIApplication sharedApplication].windows.firstObject;
        
    }
    [window addSubview:cover];
    //设置尺寸
    cover.frame=window.bounds;
    //防止用alpah该出来的透明影响子控件
    cover.backgroundColor=[[UIColor blackColor] colorWithAlphaComponent:0.7f];
    //4.添加popmemu
    UIImageView *popMenu=[[UIImageView alloc]init];
    popMenu.image=[UIImage systemImageNamed:@"house.fill"];
    popMenu.contentMode=UIViewContentModeScaleAspectFit;
    popMenu.userInteractionEnabled=YES;
    //设置初始位置
    CGFloat menuW=window.bounds.size.width*0.8;
    CGFloat menuH=menuW*1.2;
    popMenu.frame=CGRectMake(0, 0, menuW, menuH);
    //居中显示
    popMenu.center=cover.center;
    popMenu.transform=CGAffineTransformMakeScale(0.01, 0.01);
    [cover addSubview:popMenu];
    
    //添加关闭按钮
    UIButton *closeBtn=[UIButton buttonWithType:UIButtonTypeCustom];
    [closeBtn setImage:[UIImage systemImageNamed:@"xmark.circle.fill"] forState:UIControlStateNormal];
    closeBtn.tintColor=[UIColor whiteColor];
    closeBtn.frame=CGRectMake(menuW - 40, 0 , 40, 40);
    [closeBtn addTarget:cover action:@selector(hide) forControlEvents:UIControlEventTouchUpInside];
    [popMenu addSubview:closeBtn];
    //4.弹出动画
    [UIView animateWithDuration:0.5 animations:^{
        popMenu.transform=CGAffineTransformIdentity;
    }completion:nil];

    
    //发现是透明的，因为父控件透明，子控件也透明-->不修改alpha就可以了
    //或者可以添加到窗口上
    
    
}
-(void)hide{
    UIView *popMenu=self.subviews.firstObject;
    [UIView animateWithDuration:0.5 animations:^{
        popMenu.transform=CGAffineTransformMakeScale(0.01, 0.01);
        self.alpha=0;
    } completion:^(BOOL finished)
     {
        [self removeFromSuperview];
    }];
}

@end
