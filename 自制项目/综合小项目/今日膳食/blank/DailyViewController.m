//
//  DailyViewController.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "DailyViewController.h"
#import <Masonry/Masonry.h>
@interface DailyViewController ()

@end

@implementation DailyViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 设置背景色
    self.view.backgroundColor = [UIColor whiteColor];
    
    // 设置导航栏标题
    self.title = @"Daily";
    
    // 添加一个示例标签
    UILabel *label = [[UILabel alloc] init];
    label.text = @"这是Daily页面";
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont systemFontOfSize:24];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:label];
    
    // 使用Auto Layout居中显示
    if (label) {
        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.centerY.equalTo(self.view);
        }];
    }
//    [NSLayoutConstraint activateConstraints:@[
//        [label.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
//        [label.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor]
//    ]];
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // 在 Daily 页面显示导航栏
    [self.navigationController setNavigationBarHidden:NO animated:animated];
}
@end

