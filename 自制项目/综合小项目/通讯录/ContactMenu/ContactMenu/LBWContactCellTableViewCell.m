#import "LBWContactCellTableViewCell.h"
#import "LBWContact.h"
#import <Masonry/Masonry.h>

@interface LBWContactCellTableViewCell ()

// 1. 使用私有属性，保持接口整洁
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *phoneLabel;
@property (nonatomic, strong) UILabel *initialLabel;

@end

@implementation LBWContactCellTableViewCell

#pragma mark - Initializer

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        // 只有初始化时才添加 UI 组件，避免重复创建
        [self setupUI];
        [self setupConstraints];
    }
    return self;
}

#pragma mark - Lazy Loading (懒加载)
// 使用懒加载可以使 setupUI 更加清晰，且确保控件在需要时才创建

- (UIImageView *)iconView {
    if (!_iconView) {
        _iconView = [[UIImageView alloc] init];
        _iconView.backgroundColor = [UIColor systemGray6Color];
        _iconView.layer.cornerRadius = 20;
        _iconView.clipsToBounds = YES;
    }
    return _iconView;
}

- (UILabel *)initialLabel {
    if (!_initialLabel) {
        _initialLabel = [[UILabel alloc] init];
        _initialLabel.textColor = [UIColor whiteColor];
        _initialLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightBold];
        _initialLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _initialLabel;
}

- (UILabel *)nameLabel {
    if (!_nameLabel) {
        _nameLabel = [[UILabel alloc] init];
        _nameLabel.font = [UIFont systemFontOfSize:16];
        _nameLabel.textColor = [UIColor darkTextColor];
    }
    return _nameLabel;
}

- (UILabel *)phoneLabel {
    if (!_phoneLabel) {
        _phoneLabel = [[UILabel alloc] init];
        _phoneLabel.font = [UIFont systemFontOfSize:13];
        _phoneLabel.textColor = [UIColor grayColor];
    }
    return _phoneLabel;
}

#pragma mark - Setup Methods

- (void)setupUI {
    [self.contentView addSubview:self.iconView];
    [self.iconView addSubview:self.initialLabel]; // 将文字加在背景图上
    [self.contentView addSubview:self.nameLabel];
    [self.contentView addSubview:self.phoneLabel];
}

- (void)setupConstraints {
    [self.iconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(15);
        make.centerY.equalTo(self.contentView);
        make.width.height.mas_equalTo(40);
    }];

    [self.initialLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.iconView);
    }];

    [self.nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.iconView.mas_right).offset(12);
        make.top.equalTo(self.iconView).offset(2);
        make.right.lessThanOrEqualTo(self.contentView).offset(-15); // 防御：文字过长不超出边界
    }];

    [self.phoneLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.nameLabel);
        make.bottom.equalTo(self.iconView).offset(-2);
        make.right.equalTo(self.nameLabel);
    }];
}

#pragma mark - Setter

- (void)setContact:(LBWContact *)contact {
    _contact = contact;
    
    // 数据绑定
    self.nameLabel.text = contact.name ?: @"未知";
    self.phoneLabel.text = contact.phoneNumber ?: @"无电话号码";
    
    // 头像首字母处理
    if (contact.name.length > 0) {
        self.initialLabel.text = [[contact.name substringToIndex:1] uppercaseString];
    } else {
        self.initialLabel.text = @"?";
    }
    
    // 设置背景颜色
    self.iconView.backgroundColor = [self colorFromName:contact.name];
}

#pragma mark - Helper

- (UIColor *)colorFromName:(NSString *)name {
    if (!name || name.length == 0) return [UIColor lightGrayColor];
    
    // 使用 Hash 生成颜色是业内常用技巧，可以保持一致性
    NSUInteger hash = [name hash];
    CGFloat hue = (CGFloat)(hash % 256) / 256.0; // 0.0 ~ 1.0
    
    // 调低饱和度 (Saturation) 和 亮度 (Brightness) 可以避免颜色过于“扎眼”
    // 0.4~0.6 的饱和度通常会看起来更高级
    return [UIColor colorWithHue:hue saturation:0.5 brightness:0.8 alpha:1.0];
}

@end
