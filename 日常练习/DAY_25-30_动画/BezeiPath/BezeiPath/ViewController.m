//
//  ViewController.m
//  BezeiPath
//
//  Created by zjs on 2026/2/2.
//

// 在你的 .m 文件中
#import "ViewController.h"
#import"GooeyBadgeView.h"

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    GooeyBadgeView *badge = [[GooeyBadgeView alloc] initWithFrame:self.view.bounds];
        [self.view addSubview:badge];
}

@end
