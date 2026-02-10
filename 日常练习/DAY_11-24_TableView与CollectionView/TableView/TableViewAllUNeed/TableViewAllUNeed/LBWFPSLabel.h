//
//  LBWFPSLabel.h
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
/*
 * FPS性能监控
 实时显示应用的帧率，帮助检测滚动性能
 */

@interface LBWFPSLabel : UILabel
//创建并显示FPS标签，view通常添加在window上，可以全局看见
+(instancetype)showFPSLabelInView:(UIView *)view;


//开始监控
-(void)startMonitoring;


//停止监控
-(void)stopMonitoring;

@end

NS_ASSUME_NONNULL_END
