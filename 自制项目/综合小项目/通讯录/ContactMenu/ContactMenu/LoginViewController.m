#import "LoginViewController.h"
#import "Masonry.h"
#import "LBWTableViewCOntroller.h"

@interface LoginViewController ()

// 所有的 UI 控件都声明为属性，以便在全类（包括懒加载和约束方法）中使用
@property (strong, nonatomic) UIView *containerView;
@property (strong, nonatomic) UILabel *accountLabel;
@property (strong, nonatomic) UITextField *accountField;
@property (strong, nonatomic) UILabel *pwdLabel;
@property (strong, nonatomic) UITextField *pwdField;

@property (strong, nonatomic) UILabel *remLabel;
@property (strong, nonatomic) UISwitch *keeppwd;
@property (strong, nonatomic) UILabel *autoLabel;
@property (strong, nonatomic) UISwitch *autologin;

@property (strong, nonatomic) UIButton *loginBtn;

@end

@implementation LoginViewController

#pragma mark - Life Cycle

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    [self setupConstraints];
    [self addtarget];
}

#pragma mark - Lazy Loading (懒加载)
// 每一个控件的 Getter 方法。只有在第一次调用 self.xxx 时才会创建对象。
- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [UIView new];
        _containerView.backgroundColor = [UIColor colorWithRed:244/255.0 green:190/255.0 blue:220/255.0 alpha:1.0];
    }
    return _containerView;
}

- (UILabel *)accountLabel {
    if (!_accountLabel) {
        _accountLabel = [self createLabelWithText:@"账号："];
    }
    return _accountLabel;
}

- (UITextField *)accountField {
    if (!_accountField) {
        _accountField = [self createTextFieldWithPlaceholder:@"请输入账号..."];
    }
    return _accountField;
}

- (UILabel *)pwdLabel {
    if (!_pwdLabel) {
        _pwdLabel = [self createLabelWithText:@"密码："];
    }
    return _pwdLabel;
}

- (UITextField *)pwdField {
    if (!_pwdField) {
        _pwdField = [self createTextFieldWithPlaceholder:@"请输入密码..."];
        _pwdField.secureTextEntry = YES;
    }
    return _pwdField;
}

- (UILabel *)remLabel {
    if (!_remLabel) {
        _remLabel = [self createLabelWithText:@"记住密码"];
    }
    return _remLabel;
}

- (UISwitch *)keeppwd {
    if (!_keeppwd) {
        _keeppwd = [UISwitch new];
    }
    return _keeppwd;
}

- (UILabel *)autoLabel {
    if (!_autoLabel) {
        _autoLabel = [self createLabelWithText:@"自动登录"];
    }
    return _autoLabel;
}

- (UISwitch *)autologin {
    if (!_autologin) {
        _autologin = [UISwitch new];
    }
    return _autologin;
}

- (UIButton *)loginBtn {
    if (!_loginBtn) {
        _loginBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_loginBtn setTitle:@"登录" forState:UIControlStateNormal];
        [_loginBtn setTitleColor:[UIColor lightGrayColor] forState:UIControlStateDisabled];
        [_loginBtn setTitleColor:[UIColor blueColor] forState:UIControlStateNormal];
        _loginBtn.enabled = NO;
        
    }
    return _loginBtn;
}

#pragma mark - Setup function
-(void)setupUI{
    self.view.backgroundColor = [UIColor whiteColor];
    self.title = @"欢迎进入我的通讯录";
    // 此时调用 self.xxx 会触发懒加载方法并返回创建好的对象
    [self.view addSubview:self.containerView];
    
    [self.containerView addSubview:self.accountLabel];
    [self.containerView addSubview:self.accountField];
    
    [self.containerView addSubview:self.pwdLabel];
    [self.containerView addSubview:self.pwdField];
    
    [self.view addSubview:self.remLabel];
    [self.view addSubview:self.keeppwd];
    
    [self.view addSubview:self.autoLabel];
    [self.view addSubview:self.autologin];
    
    [self.view addSubview:self.loginBtn];
}
-(void)setupConstraints{
    // 由于使用了属性和懒加载，这里可以直接使用 self.xxx 访问所有变量
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(80);
        make.left.equalTo(self.view).offset(20);
        make.right.equalTo(self.view).offset(-20);
        make.height.mas_equalTo(150);
    }];

    [self.accountLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView).offset(20);
        make.top.equalTo(self.containerView).offset(30);
        make.width.mas_equalTo(60);
    }];

    [self.accountField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.accountLabel.mas_right).offset(10);
        make.right.equalTo(self.containerView).offset(-20);
        make.centerY.equalTo(self.accountLabel);
        make.height.mas_equalTo(35);
    }];

    [self.pwdLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.accountLabel);
        make.top.equalTo(self.accountLabel.mas_bottom).offset(30);
        make.width.equalTo(self.accountLabel);
    }];

    [self.pwdField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.accountField);
        make.right.equalTo(self.accountField);
        make.centerY.equalTo(self.pwdLabel);
        make.height.equalTo(self.accountField);
    }];

    [self.remLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView);
        make.top.equalTo(self.containerView.mas_bottom).offset(30);
    }];

    [self.keeppwd mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.remLabel.mas_right).offset(10);
        make.centerY.equalTo(self.remLabel);
    }];

    [self.autologin mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.containerView);
        make.centerY.equalTo(self.remLabel);
    }];

    [self.autoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.autologin.mas_left).offset(-10);
        make.centerY.equalTo(self.remLabel);
    }];

    [self.loginBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.remLabel.mas_bottom).offset(50);
        make.centerX.equalTo(self.view);
    }];
}

#pragma mark - addtarget
-(void)addtarget{
    [self.accountField addTarget:self action:@selector(textDidChange) forControlEvents:UIControlEventEditingChanged];
    [self.pwdField addTarget:self action:@selector(textDidChange) forControlEvents:UIControlEventEditingChanged];
    [self.keeppwd addTarget:self action:@selector(keepPwdDidChange:) forControlEvents:UIControlEventValueChanged];
    [self.autologin addTarget:self action:@selector(autoLoginDidChange:) forControlEvents:UIControlEventValueChanged];
    [self.loginBtn addTarget:self action:@selector(loginBtnCliked) forControlEvents:UIControlEventTouchUpInside];
}

#pragma mark - 辅助方法
- (UILabel *)createLabelWithText:(NSString *)text {
    UILabel *label = [UILabel new];
    label.text = text;
    label.font = [UIFont systemFontOfSize:16];
    return label;
}

- (UITextField *)createTextFieldWithPlaceholder:(NSString *)placeholder {
    UITextField *tf = [UITextField new];
    tf.placeholder = placeholder;
    tf.borderStyle = UITextBorderStyleRoundedRect;
    tf.backgroundColor = [UIColor whiteColor];
    return tf;
}

#pragma mark - change function
- (void)textDidChange {
    self.loginBtn.enabled = (self.accountField.text.length > 0 && self.pwdField.text.length > 0);
}

- (void)keepPwdDidChange:(UISwitch *)sender {
    if (sender.isOn == NO) {
        [self.autologin setOn:NO animated:YES];
    }
}

- (void)autoLoginDidChange:(UISwitch *)sender {
    if (sender.isOn == YES) {
        [self.keeppwd setOn:YES animated:YES];
    }
}

#pragma mark - Logic function
- (void)showLoginError {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"登录失败"
                                                                   message:@"账号或密码错误，请重新输入"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil];
    [alert addAction:okAction];
    [self presentViewController:alert animated:YES completion:nil];
}

-(void)loginBtnCliked{
    NSString *account = self.accountField.text;
    NSString *password = self.pwdField.text;
    
    if([account isEqualToString:@"Admin"] && [password isEqualToString:@"123456"]) {
        LBWTableViewCOntroller *tableVC = [[LBWTableViewCOntroller alloc] init];
        tableVC.userName = account;
        [self.navigationController pushViewController:tableVC animated:YES];
    } else {
        [self showLoginError];
    }
}

@end
