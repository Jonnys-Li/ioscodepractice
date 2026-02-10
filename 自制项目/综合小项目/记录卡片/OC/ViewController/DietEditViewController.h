//
//  DietEditViewController.h
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import <UIKit/UIKit.h>
#import "DietRecord.h"

NS_ASSUME_NONNULL_BEGIN

@interface DietEditViewController : UIViewController

@property (nonatomic, strong) DietRecord *record;
@property (nonatomic, copy) void(^completionBlock)(void);

@end

NS_ASSUME_NONNULL_END



