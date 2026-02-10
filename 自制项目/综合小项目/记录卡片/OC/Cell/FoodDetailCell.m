//
//  FoodDetailCell.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "FoodDetailCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"

@interface FoodDetailCell()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UIButton *cameraButton;
@property (nonatomic, strong) UIImageView *foodImageView;

@end

@implementation FoodDetailCell

- (instancetype)init {
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = CellBackgroundColor();
    
    self.containerView = [[UIView alloc] init];
    self.containerView.backgroundColor = containerColor();
    self.containerView.layer.cornerRadius = 12;
    [self addSubview:self.containerView];
    
    // 文本输入框
    self.textField = [[UITextField alloc] init];
    self.textField.placeholder = @"添加食物详情";
    self.textField.textColor = [UIColor whiteColor];
    self.textField.font = [UIFont systemFontOfSize:16];
    self.textField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:@"添加食物详情" 
                        attributes:@{NSForegroundColorAttributeName: [UIColor colorWithWhite:1.0 alpha:0.5]}];
    [self.textField addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [self.containerView addSubview:self.textField];
    
    // 食物图片视图
    self.foodImageView = [[UIImageView alloc] init];
    self.foodImageView.contentMode = UIViewContentModeScaleAspectFill;
    self.foodImageView.clipsToBounds = YES;
    self.foodImageView.layer.cornerRadius = 8;
    self.foodImageView.hidden = YES;
    [self.containerView addSubview:self.foodImageView];
    
    // 相机按钮
    self.cameraButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.cameraButton setImage:[UIImage systemImageNamed:@"camera.fill"] forState:UIControlStateNormal];
    self.cameraButton.tintColor = [UIColor whiteColor];
    [self.cameraButton addTarget:self action:@selector(cameraButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.containerView addSubview:self.cameraButton];
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(0, 12, 0, 16));
    }];
    
    [self.textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView).offset(16);
        make.centerY.equalTo(self.containerView);
        make.right.equalTo(self.foodImageView.mas_left).offset(-12);
        make.height.equalTo(@40);
    }];
    
    [self.foodImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.cameraButton.mas_left).offset(-12);
        make.centerY.equalTo(self.containerView);
        make.size.mas_equalTo(CGSizeMake(50, 50));
    }];
    
    [self.cameraButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.containerView).offset(-16);
        make.centerY.equalTo(self.containerView);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
}

- (void)textFieldDidChange:(UITextField *)textField {
    if ([self.delegate respondsToSelector:@selector(foodDetailCell:didChangeText:)]) {
        [self.delegate foodDetailCell:self didChangeText:textField.text ?: @""];
    }
}

- (void)cameraButtonTapped:(UIButton *)sender {
    if ([self.delegate respondsToSelector:@selector(foodDetailCellDidTapCamera:)]) {
        [self.delegate foodDetailCellDidTapCamera:self];
    }
}

- (void)setText:(NSString *)text {
    _text = text;
    self.textField.text = text;
}

- (void)setFoodImage:(UIImage *)foodImage {
    _foodImage = foodImage;
    if (foodImage) {
        self.foodImageView.image = foodImage;
        self.foodImageView.hidden = NO;
        [self.cameraButton setImage:nil forState:UIControlStateNormal];
    } else {
        self.foodImageView.hidden = YES;
        [self.cameraButton setImage:[UIImage systemImageNamed:@"camera.fill"] forState:UIControlStateNormal];
    }
}

- (CGFloat)cellHeight {
    return 60.0;
}

@end

