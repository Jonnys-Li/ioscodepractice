//
//  DietTimeCell.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "DietTimeCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"

@interface DietTimeCell ()

@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) UILabel *timeValueLabel;
@property (nonatomic, strong) UIImageView *editIcon;
@property (nonatomic, strong) UIButton *timeButton;
@property (nonatomic, strong) UIPickerView *pickerView;
@property (nonatomic, strong) UIView *pickerSelectionIndicator;
@property (nonatomic, assign) BOOL isExpanded;

// 日期数据
@property (nonatomic, strong) NSArray *dateArray;
@property (nonatomic, strong) NSArray *hourArray;
@property (nonatomic, strong) NSArray *minuteArray;

// 选中的索引
@property (nonatomic, assign) NSInteger selectedDateIndex;
@property (nonatomic, assign) NSInteger selectedHourIndex;
@property (nonatomic, assign) NSInteger selectedMinuteIndex;

@end

@implementation DietTimeCell

- (instancetype)init {
    self = [super init];
    if (self) {
        self.selectedDate = [NSDate date];
        self.isExpanded = NO;
        [self setupUI];
        [self setupData];
    }
    return self;
}

- (void)setupData {
    // 生成日期数组（今天前后各7天）
    NSMutableArray *dates = [NSMutableArray array];
    NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
    dateFormatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    for (int i = -7; i <= 7; i++) {
        NSDate *date = [calendar dateByAddingUnit:NSCalendarUnitDay value:i toDate:[NSDate date] options:0];
        [dates addObject:date];
    }
    self.dateArray = dates;
    
    // 找到今天的索引
    self.selectedDateIndex = 7; // 今天在数组中间位置
    
    // 生成小时数组
    NSMutableArray *hours = [NSMutableArray array];
    for (int i = 0; i < 24; i++) {
        [hours addObject:[NSString stringWithFormat:@"%02d", i]];
    }
    self.hourArray = hours;
    
    // 生成分钟数组
    NSMutableArray *minutes = [NSMutableArray array];
    for (int i = 0; i < 60; i++) {
        [minutes addObject:[NSString stringWithFormat:@"%02d", i]];
    }
    self.minuteArray = minutes;
    
    // 设置当前时间
    NSDateComponents *components = [calendar components:NSCalendarUnitHour | NSCalendarUnitMinute fromDate:[NSDate date]];
    self.selectedHourIndex = components.hour;
    self.selectedMinuteIndex = components.minute;
    
    [self updateTimeLabel];
}

- (void)setupUI {
    self.backgroundColor = CellBackgroundColor();
    
    // 容器视图
    self.containerView = [[UIView alloc] init];
    self.containerView.backgroundColor = containerColor();
    self.containerView.layer.cornerRadius = 12;
    [self addSubview:self.containerView];
    
    // 时间标签
    self.timeLabel = [[UILabel alloc] init];
    self.timeLabel.text = @"时间";
    self.timeLabel.textColor = [UIColor whiteColor];
    self.timeLabel.font = [UIFont systemFontOfSize:16];
    [self.containerView addSubview:self.timeLabel];
    
    // 时间值标签
    self.timeValueLabel = [[UILabel alloc] init];
    self.timeValueLabel.textColor = [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0];
    self.timeValueLabel.font = [UIFont systemFontOfSize:16];
    [self.containerView addSubview:self.timeValueLabel];
    
    // 编辑图标
    self.editIcon = [[UIImageView alloc] init];
    self.editIcon.image = [self createEditIcon];
    self.editIcon.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:self.editIcon];
    
    // 时间按钮（用于点击展开）
    self.timeButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.timeButton addTarget:self action:@selector(timeButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.containerView addSubview:self.timeButton];
    
    // 选择器视图
    self.pickerView = [[UIPickerView alloc] init];
    self.pickerView.delegate = self;
    self.pickerView.dataSource = self;
    self.pickerView.backgroundColor = [UIColor clearColor];
    self.pickerView.hidden = YES;
    [self.containerView addSubview:self.pickerView];
    
    // 选中行指示器
    self.pickerSelectionIndicator = [[UIView alloc] init];
    self.pickerSelectionIndicator.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.1];
    self.pickerSelectionIndicator.layer.cornerRadius = 4;
    self.pickerSelectionIndicator.hidden = YES;
    [self.pickerView addSubview:self.pickerSelectionIndicator];
    
    [self setupConstraints];
}

- (UIImage *)createEditIcon {
    CGSize size = CGSizeMake(16, 16);
    UIGraphicsBeginImageContextWithOptions(size, NO, 0);
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    // 绘制铅笔图标（简化版）
    CGContextSetStrokeColorWithColor(context, [UIColor colorWithRed:1.0 green:0.65 blue:0.0 alpha:1.0].CGColor);
    CGContextSetLineWidth(context, 1.5);
    CGContextSetLineCap(context, kCGLineCapRound);
    
    // 绘制笔身
    CGContextMoveToPoint(context, 4, 12);
    CGContextAddLineToPoint(context, 8, 8);
    CGContextAddLineToPoint(context, 12, 4);
    
    // 绘制笔尖
    CGContextMoveToPoint(context, 12, 4);
    CGContextAddLineToPoint(context, 10, 2);
    
    CGContextStrokePath(context);
    
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

- (void)setupConstraints {
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(0, 12, 0, 16));
    }];
    
    [self.timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.containerView).offset(16);
        make.top.equalTo(self.containerView).offset(16);
    }];
    
    [self.timeValueLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.editIcon.mas_left).offset(-8);
        make.centerY.equalTo(self.timeLabel);
    }];
    
    [self.editIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.containerView).offset(-16);
        make.centerY.equalTo(self.timeLabel);
        make.width.height.equalTo(@16);
    }];
    
    [self.timeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.containerView);
        make.top.equalTo(self.containerView);
        make.height.equalTo(@50);
    }];
    
    [self.pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.containerView);
        make.top.equalTo(self.timeButton.mas_bottom);
        make.height.equalTo(@200);
        make.bottom.equalTo(self.containerView).offset(-16);
    }];
    
    // 延迟设置选中指示器约束，需要在pickerView布局完成后
    dispatch_async(dispatch_get_main_queue(), ^{
        [self updateSelectionIndicatorFrame];
    });
}

- (void)updateSelectionIndicatorFrame {
    if (!self.isExpanded || self.pickerView.hidden) {
        return;
    }
    
    CGFloat rowHeight = 44;
    CGFloat pickerHeight = 200;
    CGFloat centerY = pickerHeight / 2.0;
    
    [self.pickerSelectionIndicator mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.pickerView).offset(16);
        make.right.equalTo(self.pickerView).offset(-16);
        make.centerY.equalTo(self.pickerView);
        make.height.equalTo(@(rowHeight));
    }];
}

- (void)timeButtonTapped:(UIButton *)sender {
    self.isExpanded = !self.isExpanded;
    [self updatePickerVisibility];
}

- (void)updatePickerVisibility {
    if (self.isExpanded) {
        self.pickerView.hidden = NO;
        self.pickerSelectionIndicator.hidden = NO;
        [self.pickerView selectRow:self.selectedDateIndex inComponent:0 animated:NO];
        [self.pickerView selectRow:self.selectedHourIndex inComponent:1 animated:NO];
        [self.pickerView selectRow:self.selectedMinuteIndex inComponent:2 animated:NO];
        
        // 延迟更新指示器位置，确保pickerView已布局
        dispatch_async(dispatch_get_main_queue(), ^{
            [self updateSelectionIndicatorFrame];
        });
    } else {
        self.pickerView.hidden = YES;
        self.pickerSelectionIndicator.hidden = YES;
    }
    
    // 通知父视图更新高度
    if ([self.delegate respondsToSelector:@selector(dietTimeCell:didSelectTime:)]) {
        [self.delegate dietTimeCell:self didSelectTime:self.selectedDate];
    }
}

- (void)updateTimeLabel {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
    
    NSDate *selectedDate = self.dateArray[self.selectedDateIndex];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *components = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:selectedDate];
    NSDateComponents *todayComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:[NSDate date]];
    
    NSString *dateString;
    if (components.year == todayComponents.year &&
        components.month == todayComponents.month &&
        components.day == todayComponents.day) {
        dateString = @"今天";
    } else {
        formatter.dateFormat = @"M月d日 EEE";
        dateString = [formatter stringFromDate:selectedDate];
    }
    
    NSString *timeString = [NSString stringWithFormat:@"%@, %@:%@", dateString, 
                            self.hourArray[self.selectedHourIndex],
                            self.minuteArray[self.selectedMinuteIndex]];
    
    self.timeValueLabel.text = timeString;
    
    // 更新selectedDate
    NSDateComponents *dateComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitHour | NSCalendarUnitMinute fromDate:selectedDate];
    dateComponents.hour = self.selectedHourIndex;
    dateComponents.minute = self.selectedMinuteIndex;
    self.selectedDate = [calendar dateFromComponents:dateComponents];
}

- (CGFloat)cellHeight {
    if (self.isExpanded) {
        return 266; // 50 (header) + 200 (picker) + 16 (bottom padding)
    } else {
        return 66; // 50 (header) + 16 (padding)
    }
}

#pragma mark - UIPickerViewDataSource

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 3;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    if (component == 0) {
        return self.dateArray.count;
    } else if (component == 1) {
        return self.hourArray.count;
    } else {
        return self.minuteArray.count;
    }
}

#pragma mark - UIPickerViewDelegate

- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component {
    if (component == 0) {
        NSDate *date = self.dateArray[row];
        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
        
        NSCalendar *calendar = [NSCalendar currentCalendar];
        NSDateComponents *components = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:date];
        NSDateComponents *todayComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:[NSDate date]];
        
        if (components.year == todayComponents.year &&
            components.month == todayComponents.month &&
            components.day == todayComponents.day) {
            return @"今天";
        } else {
            formatter.dateFormat = @"M月d日 EEE";
            return [formatter stringFromDate:date];
        }
    } else if (component == 1) {
        return self.hourArray[row];
    } else {
        return self.minuteArray[row];
    }
}

- (NSAttributedString *)pickerView:(UIPickerView *)pickerView attributedTitleForRow:(NSInteger)row forComponent:(NSInteger)component {
    NSString *title = [self pickerView:pickerView titleForRow:row forComponent:component];
    UIColor *textColor = [UIColor whiteColor];
    
    // 选中行使用更亮的颜色
    NSInteger selectedRow = [pickerView selectedRowInComponent:component];
    if (row == selectedRow) {
        textColor = [UIColor whiteColor];
    } else {
        textColor = [UIColor colorWithWhite:1.0 alpha:0.5];
    }
    
    return [[NSAttributedString alloc] initWithString:title attributes:@{NSForegroundColorAttributeName: textColor}];
}

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component {
    if (component == 0) {
        self.selectedDateIndex = row;
    } else if (component == 1) {
        self.selectedHourIndex = row;
    } else {
        self.selectedMinuteIndex = row;
    }
    
    [self updateTimeLabel];
    
    // 刷新picker以更新文字颜色
    [pickerView reloadAllComponents];
    [pickerView selectRow:self.selectedDateIndex inComponent:0 animated:NO];
    [pickerView selectRow:self.selectedHourIndex inComponent:1 animated:NO];
    [pickerView selectRow:self.selectedMinuteIndex inComponent:2 animated:NO];
    
    if ([self.delegate respondsToSelector:@selector(dietTimeCell:didSelectTime:)]) {
        [self.delegate dietTimeCell:self didSelectTime:self.selectedDate];
    }
}

- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component {
    return 44;
}

@end

