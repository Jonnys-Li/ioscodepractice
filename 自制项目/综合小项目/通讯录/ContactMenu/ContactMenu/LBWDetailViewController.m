////
////  LBWDetailViewController.m
////  ContactMenu
////
////  Created by zjs on 2026/1/4.
////
//#import <Masonry/Masonry.h>
//#import "LBWDetailViewController.h"
//#import "LBWContact.h"
//
//@interface LBWDetailViewController ()
//
//@end
//
//@implementation LBWDetailViewController
//
//- (void)viewDidLoad {
//    [super viewDidLoad];
//    self.view.backgroundColor=[UIColor whiteColor];
//    self.title=self.contact.name;
//    // 粉色背景容器
//    UIView *containerView = [UIView new];
//    containerView.backgroundColor = [UIColor colorWithRed:244/255.0 green:190/255.0 blue:220/255.0 alpha:1.0];
//    containerView.layer.cornerRadius=15;
//    [self.view addSubview:containerView];
//    
//    UILabel *phoneLabel = [[UILabel alloc] init];
//        phoneLabel.textAlignment = NSTextAlignmentCenter;
//        phoneLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
//    phoneLabel.text = [NSString stringWithFormat:@"电话：%@", self.contact.phoneNumber];
//    [containerView addSubview:phoneLabel];
//
//    //  创建拨打按钮
//        UIButton *callButton = [UIButton buttonWithType:UIButtonTypeSystem];
//        [callButton setTitle:@"立即拨号" forState:UIControlStateNormal];
//        [callButton setBackgroundColor:[UIColor systemGreenColor]];
//        [callButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
//        callButton.layer.cornerRadius = 8;
//        [callButton addTarget:self action:@selector(makeCall) forControlEvents:UIControlEventTouchUpInside];
//        [containerView addSubview:callButton]; // 注意：添加到 containerView 上
//    
//    // --- Masonry 约束部分 ---
//
//        // 容器视图约束：放在屏幕中心，宽高固定
//        [containerView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.centerX.equalTo(self.view);       // 水平居中
//            make.centerY.equalTo(self.view).offset(-50); // 垂直居中稍微往上一点
//            make.width.mas_equalTo(300);          // 宽度 300
//            make.height.mas_equalTo(200);         // 高度 200
//        }];
//
//        // 电话 Label 约束：放在容器内部顶部
//        [phoneLabel mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.equalTo(containerView).offset(40); // 距离容器顶部 40
//            make.left.right.equalTo(containerView);     // 左右撑满容器
//            make.height.mas_equalTo(30);
//        }];
//
//        // 按钮约束：放在 Label 下方
//        [callButton mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.equalTo(phoneLabel.mas_bottom).offset(30); // 距离 Label 底部 30
//            make.centerX.equalTo(containerView);                // 容器内水平居中
//            make.width.mas_equalTo(150);                        // 按钮宽度 150
//            make.height.mas_equalTo(44);                        // 按钮高度 44
//        }];
//    // Do any additional setup after loading the view.
//}
//// 拨号方法实现
//- (void)makeCall {
//    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"正在拨号中。。。"
//                                                                   message:@"请稍后"
//                                                            preferredStyle:UIAlertControllerStyleAlert];
//    
//    UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"挂断"
//                                                       style:UIAlertActionStyleDefault
//                                                     handler:nil];
//    
//    [alert addAction:okAction];
//    
//    // 弹出提示框
//    [self presentViewController:alert animated:YES completion:nil];
//    
//}
///*
//#pragma mark - Navigation
//
//// In a storyboard-based application, you will often want to do a little preparation before navigation
//- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
//    // Get the new view controller using [segue destinationViewController].
//    // Pass the selected object to the new view controller.
//}
//*/
//
//@end
#import "LBWDetailViewController.h"
#import "LBWContact.h"
#import <Masonry/Masonry.h>

@interface LBWDetailViewController ()

// 属性声明：便于在全类访问，同时支持懒加载
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UILabel *phoneLabel;
@property (nonatomic, strong) UIButton *callButton;

@end

@implementation LBWDetailViewController

#pragma mark - Life Cycle

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupBaseConfig];
    [self setupUI];
    [self setupConstraints];
    [self updateDisplayData];
}

#pragma mark - Lazy Loading (懒加载)

- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [UIView new];
        // 延续你喜欢的粉色风格
        _containerView.backgroundColor = [UIColor colorWithRed:244/255.0 green:190/255.0 blue:220/255.0 alpha:1.0];
        _containerView.layer.cornerRadius = 15;
        // 增加一点阴影，让卡片看起来更立体
        _containerView.layer.shadowColor = [UIColor blackColor].CGColor;
        _containerView.layer.shadowOffset = CGSizeMake(0, 2);
        _containerView.layer.shadowOpacity = 0.1;
        _containerView.layer.shadowRadius = 10;
    }
    return _containerView;
}

- (UILabel *)phoneLabel {
    if (!_phoneLabel) {
        _phoneLabel = [[UILabel alloc] init];
        _phoneLabel.textAlignment = NSTextAlignmentCenter;
        _phoneLabel.font = [UIFont systemFontOfSize:20 weight:UIFontWeightBold];
        _phoneLabel.textColor = [UIColor darkGrayColor];
//        // 动态赋值（getter方法内部只初始化）
//        _phoneLabel.text = [NSString stringWithFormat:@"电话：%@", self.contact.phoneNumber];
    }
    return _phoneLabel;
}

- (UIButton *)callButton {
    if (!_callButton) {
        _callButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [_callButton setTitle:@"立即拨号" forState:UIControlStateNormal];
        [_callButton setBackgroundColor:[UIColor systemGreenColor]];
        [_callButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        _callButton.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
        _callButton.layer.cornerRadius = 22; // 圆角为高度一半，呈现胶囊状
        [_callButton addTarget:self action:@selector(makeCall) forControlEvents:UIControlEventTouchUpInside];
    }
    return _callButton;
}

#pragma mark - Setup Methods

- (void)setupBaseConfig {
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.title = self.contact.name;
}

- (void)setupUI {
    [self.view addSubview:self.containerView];
    [self.containerView addSubview:self.phoneLabel];
    [self.containerView addSubview:self.callButton];
}

- (void)setupConstraints {
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.centerY.equalTo(self.view).offset(-60);
        make.width.mas_equalTo(320);
        make.height.mas_equalTo(220);
    }];

    [self.phoneLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView).offset(50);
        make.left.right.equalTo(self.containerView).inset(20);
    }];

    [self.callButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.containerView).offset(-40);
        make.centerX.equalTo(self.containerView);
        make.width.mas_equalTo(180);
        make.height.mas_equalTo(44);
    }];
}

#pragma mark - Actions (拨号逻辑)

- (void)makeCall {
    NSString *number = self.contact.phoneNumber;
    if (number.length == 0) return;

    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"确认呼叫"
                                                                   message:number
                                                            preferredStyle:UIAlertControllerStyleActionSheet];

    UIAlertAction *callAction = [UIAlertAction actionWithTitle:@"呼叫" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        
        // 1. 准备拨号字符串
        NSString *phoneStr = [NSString stringWithFormat:@"tel://%@", number];
        NSURL *url = [NSURL URLWithString:phoneStr];

        // 2. 核心判断：检查设备是否能打开 URL（真机可打开，模拟器通常不可打开）
        if ([[UIApplication sharedApplication] canOpenURL:url]) {
            [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:nil];
        } else {
            // 3. 模拟器特殊处理：弹出一个逼真的模拟通话界面
            [self showMockCallingUI:number];
        }
    }];

    [alert addAction:callAction];
    [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    
    // iPad 适配
    alert.popoverPresentationController.sourceView = self.callButton;
    [self presentViewController:alert animated:YES completion:nil];
}

// 模拟通话界面的辅助方法
- (void)showMockCallingUI:(NSString *)phoneNumber {
    UIAlertController *callingAlert = [UIAlertController alertControllerWithTitle:@"正在通话..."
                                                                          message:[NSString stringWithFormat:@"\n对方号码：%@\n\n(正在拨号中。。。)", phoneNumber]
                                                                   preferredStyle:UIAlertControllerStyleAlert];
    
    // 增加一个红色的“挂断”按钮
    UIAlertAction *hangup = [UIAlertAction actionWithTitle:@"挂断" style:UIAlertActionStyleDestructive handler:nil];
    [callingAlert addAction:hangup];
    
    [self presentViewController:callingAlert animated:YES completion:nil];
}
#pragma mark-update method
- (void)updateDisplayData {
    self.phoneLabel.text = [NSString stringWithFormat:@"电话：%@", self.contact.phoneNumber];
    self.title = self.contact.name;
}

@end
