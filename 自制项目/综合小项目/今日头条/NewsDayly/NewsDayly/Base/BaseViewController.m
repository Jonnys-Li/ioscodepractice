//
//  BaseViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "BaseViewController.h"
#import <MJRefresh/MJRefresh.h>
#import "FPSMonitor.h"
@interface BaseViewController ()

@end

@implementation BaseViewController



- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor whiteColor];
    [self setupSubviews];
}

-(void)setupSubviews{
    //子类去重写
}




@end
