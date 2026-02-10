//
//  RecentlyLoggedView.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "RecentlyLoggedView.h"
IB_DESIGNABLE
@interface RecentlyLoggedView ()

@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *addButton;

@end

@implementation RecentlyLoggedView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.text = @"Recently Logged";
    self.titleLabel.font = [UIFont boldSystemFontOfSize:18];
    self.titleLabel.textColor = [UIColor blackColor];
    [self addSubview:self.titleLabel];
    
    self.addButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [self.addButton setTitle:@"Add to Breakfast" forState:UIControlStateNormal];
    self.addButton.titleLabel.font = [UIFont systemFontOfSize:16];
    self.addButton.backgroundColor = [UIColor whiteColor];
    self.addButton.layer.cornerRadius = 12;
    self.addButton.layer.borderWidth = 1;
    self.addButton.layer.borderColor = [UIColor lightGrayColor].CGColor;
    [self.addButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [self.addButton addTarget:self action:@selector(addButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:self.addButton];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    if (self.bounds.size.width == 0 || self.bounds.size.height == 0) {
        return; // 如果 frame 无效，不进行布局
    }
    
    if (self.titleLabel) {
        [self.titleLabel sizeToFit];
        self.titleLabel.frame = CGRectMake(0, 0, 
                                           self.titleLabel.frame.size.width, 
                                           self.titleLabel.frame.size.height);
    }
    
    if (self.addButton) {
        CGFloat buttonSpacing = 16;
        CGFloat buttonY = self.titleLabel ? self.titleLabel.frame.size.height + buttonSpacing : 0;
        self.addButton.frame = CGRectMake(0, buttonY, self.bounds.size.width, 50);
    }
}

- (void)updateMealTypeName:(NSString *)mealTypeName {
    [self.addButton setTitle:[NSString stringWithFormat:@"Add to %@", mealTypeName] 
                    forState:UIControlStateNormal];
}

- (void)addButtonTapped:(UIButton *)sender {
    NSString *title = [sender titleForState:UIControlStateNormal];
    // 从 "Add to Breakfast" 中提取 "Breakfast"
    NSString *mealTypeName = [title stringByReplacingOccurrencesOfString:@"Add to " withString:@""];
    
    if ([self.delegate respondsToSelector:@selector(recentlyLoggedViewDidTapAddButton:)]) {
        [self.delegate recentlyLoggedViewDidTapAddButton:mealTypeName];
    }
}

@end

