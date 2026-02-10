//
//  FPSMonitor.h
//  NewsDayly
//
//  Created by zjs on 2026/1/19.
//

#import <UIKit/UIKit.h>

@interface FPSMonitor : NSObject

+ (instancetype)sharedMonitor;
- (void)show;
- (void)hide;

@end

