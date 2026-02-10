//
//  FastingViewController.m
//  blank
//
//  Created by zjs on 2025/12/30.
//

#import "FastingViewController.h"
#import <Masonry/Masonry.h>
@interface FastingViewController()
@end

@implementation FastingViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 设置背景色
    self.view.backgroundColor = [UIColor whiteColor];
    
    // 设置导航栏标题
    self.title = @"Fasting";
    
    // 添加一个示例标签
    UILabel *label = [[UILabel alloc] init];
    label.text = @"这是Fasting页面";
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
}
/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
