#import "LBWAddView.h"
#import <Masonry/Masonry.h>

@implementation LBWAddView

-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

-(void)setupUI {
    // 1. 初始化并添加底图
    self.baseImgView = [[UIImageView alloc] initWithFrame:self.bounds];
    self.baseImgView.image=[UIImage imageNamed:@"BuDeJie"];
    [self addSubview:self.baseImgView]; // 👈 关键：添加到 self
    
    // 2. 初始化并添加广告图
    self.adImgView = [[UIImageView alloc] init];
    [self addSubview:self.adImgView];
    
    // 3. 初始化并添加跳过按钮
    self.skipBtn = [UIButton buttonWithType:UIButtonTypeCustom]; // 建议用 Custom，System 自带高亮颜色
    [self.skipBtn setTitle:@"跳过(3)" forState:UIControlStateNormal];
    [self.skipBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.skipBtn.titleLabel.font = [UIFont systemFontOfSize:14];
    
    // 设置半透明背景和圆角
    self.skipBtn.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.7];
    self.skipBtn.layer.cornerRadius = 5;
    self.skipBtn.layer.masksToBounds = YES;
    
    [self.skipBtn addTarget:self action:@selector(skip) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:self.skipBtn];
    
    // 4. 使用 Masonry 布局（既然你导入了 Masonry）
    [self.adImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [self.skipBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self).offset(60);   // 距离顶部（注意避开刘海屏安全区）
        make.right.equalTo(self).offset(-20); // 距离右边
        make.width.mas_equalTo(70);
        make.height.mas_equalTo(30);
    }];
}

-(void)skip {
    // 跳过按钮点击，通知控制器跳转
    // 通过通知或者代理来通知控制器
    [[NSNotificationCenter defaultCenter] postNotificationName:@"LBWSkipAdNotification" object:nil];
}

@end
