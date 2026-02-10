//
//  MealTypeSelectorView.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "MealTypeSelectorView.h"

@interface MealTypeSelectorView ()
//在实践中不建议NSArray用strong，因为如果外部传来一个可变数组（NSMutableArray），如果你用 strong，外部修改那个数组时，你类内部的 mealTypes 也会跟着变，这会破坏封装性。，建议用copy。
@property (nonatomic, copy) NSArray<UIButton *> *buttons;
@property (nonatomic, strong) NSArray *mealTypes;

@end

@implementation MealTypeSelectorView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.mealTypes = @[@"All", @"Breakfast", @"Lunch", @"Dinner", @"Snack"];
        self.selectedIndex = 1; // 默认选择 Breakfast
        [self setupButtons];
    }
    return self;
}

- (void)setupButtons {
    NSMutableArray *buttons = [NSMutableArray array];
    
    for (NSInteger i = 0; i < self.mealTypes.count; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
        [button setTitle:self.mealTypes[i] forState:UIControlStateNormal];
        button.titleLabel.font = [UIFont systemFontOfSize:15];
        button.layer.cornerRadius = 16;
        button.clipsToBounds = YES;
        button.tag = i;
        [button addTarget:self action:@selector(buttonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:button];
        [buttons addObject:button];
    }
    
    self.buttons = buttons;
    [self updateButtonStates];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    if (self.bounds.size.width == 0 || self.bounds.size.height == 0) {
        return; // 如果 frame 无效，不进行布局
    }
    
    if (self.buttons.count == 0) {
        return; // 如果按钮还没有创建，不进行布局
    }
    
    CGFloat startX = 0;
    CGFloat spacing = 8;
    CGFloat buttonHeight = 32;
    CGFloat yPosition = 0;
    
    CGFloat currentX = startX;
    for (UIButton *button in self.buttons) {
        [button sizeToFit];
        CGFloat buttonWidth = button.frame.size.width + 20;
        button.frame = CGRectMake(currentX, yPosition, buttonWidth, buttonHeight);
        currentX += buttonWidth + spacing;
    }
}

- (void)buttonTapped:(UIButton *)sender {
    self.selectedIndex = sender.tag;
    [self updateButtonStates];
    
    if ([self.delegate respondsToSelector:@selector(mealTypeSelectorDidSelectIndex:)]) {
        [self.delegate mealTypeSelectorDidSelectIndex:sender.tag];
    }
}

- (void)updateSelectedIndex:(NSInteger)index {
    self.selectedIndex = index;
    [self updateButtonStates];
}

- (void)updateButtonStates {
    for (NSInteger i = 0; i < self.buttons.count; i++) {
        UIButton *button = self.buttons[i];
        if (i == self.selectedIndex) {
            button.backgroundColor = [UIColor systemGreenColor];
            [button setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        } else {
            button.backgroundColor = [UIColor whiteColor];
            [button setTitleColor:[UIColor grayColor] forState:UIControlStateNormal];
            button.layer.borderWidth = 1;
            button.layer.borderColor = [UIColor lightGrayColor].CGColor;
        }
    }
}

- (NSString *)selectedMealTypeName {
    if (self.selectedIndex >= 0 && self.selectedIndex < self.mealTypes.count) {
        return self.mealTypes[self.selectedIndex];
    }
    return @"Breakfast";
}

@end

