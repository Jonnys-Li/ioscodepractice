//
//  DietListViewController.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "DietListViewController.h"
#import "DietRecord.h"
#import "LKDBHelper.h"
#import "DietEditViewController.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"
#import "ViewController.h"

@interface DietListViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray<DietRecord *> *records;
@property (nonatomic, strong) UILabel *dateLabel;
@property (nonatomic, strong) UIButton *dateButton;
@property (nonatomic, strong) NSDate *selectedDate;

@property (nonatomic, strong) UIButton *editButton;
@property (nonatomic, strong) UIView *buttonContainer;

@end

@implementation DietListViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.selectedDate = [NSDate date];
    self.records = [NSMutableArray array];
    
    [self setupUI];
    [self loadData];
}

- (void)setupUI {
    self.view.backgroundColor = BackgroundColor();
    
    // 导航栏
    UIButton *backButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [backButton setImage:[UIImage systemImageNamed:@"chevron.left"] forState:UIControlStateNormal];
    backButton.tintColor = [UIColor whiteColor];
    [backButton addTarget:self action:@selector(backButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:backButton];
    
    // 日期选择
    self.dateButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.dateButton setImage:[UIImage systemImageNamed:@"calendar"] forState:UIControlStateNormal];
    self.dateButton.tintColor = [UIColor whiteColor];
    [self.dateButton addTarget:self action:@selector(dateButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.dateButton];
    
    self.dateLabel = [[UILabel alloc] init];
    self.dateLabel.text = @"今天";
    self.dateLabel.textColor = [UIColor whiteColor];
    self.dateLabel.font = [UIFont systemFontOfSize:16];
    [self.view addSubview:self.dateLabel];
    
    // 表格视图
    self.tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.backgroundColor = BackgroundColor();
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"Cell"];
    [self.view addSubview:self.tableView];
    
    // 创建添加按钮容器
    self.buttonContainer = [[UIView alloc] init];
    self.buttonContainer.backgroundColor = BackgroundColor();
    [self.view addSubview:self.buttonContainer];
    
    // 创建添加按钮
    self.editButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.editButton setTitle:@"添加" forState:UIControlStateNormal];
    [self.editButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.editButton.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    self.editButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:1.0];
    self.editButton.layer.cornerRadius = 12;
    [self.editButton addTarget:self action:@selector(editButtonTappeda:) forControlEvents:UIControlEventTouchUpInside];
    [self.buttonContainer addSubview:self.editButton];
    
    [backButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(16);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(10);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
    [self.dateButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view).offset(-40);
        make.centerY.equalTo(backButton);
        make.size.mas_equalTo(CGSizeMake(20, 20));
    }];
    
    [self.dateLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.dateButton.mas_right).offset(8);
        make.centerY.equalTo(self.dateButton);
    }];
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(backButton.mas_bottom).offset(20);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    [self updateDateLabel];
    
    [self.buttonContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        make.height.equalTo(@80);
    }];
    
    [self.editButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.buttonContainer).offset(12);
        make.left.right.equalTo(self.buttonContainer).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        make.height.equalTo(@50);
    }];
}

- (void)updateDateLabel {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
    
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *components = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:self.selectedDate];
    NSDateComponents *todayComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:[NSDate date]];
    
    if (components.year == todayComponents.year &&
        components.month == todayComponents.month &&
        components.day == todayComponents.day) {
        self.dateLabel.text = @"今天";
    } else {
        formatter.dateFormat = @"M月d日";
        self.dateLabel.text = [formatter stringFromDate:self.selectedDate];
    }
}

- (void)loadData {
    LKDBHelper *helper = [LKDBHelper getUsingLKDBHelper];
    
    // 获取当天的记录
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd";
    NSString *dateString = [formatter stringFromDate:self.selectedDate];
    
    // 查询当天的记录，按时间倒序
    NSMutableArray *results = [helper search:[DietRecord class]
                                        where:nil
                                      orderBy:@"mealTime desc"
                                       offset:0
                                        count:100];
    
    // 筛选当天的记录
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSDateComponents *selectedComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:self.selectedDate];
    
    self.records = [NSMutableArray array];
    for (DietRecord *record in results) {
        NSDateComponents *recordComponents = [calendar components:NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay fromDate:record.mealTime];
        if (recordComponents.year == selectedComponents.year &&
            recordComponents.month == selectedComponents.month &&
            recordComponents.day == selectedComponents.day) {
            [self.records addObject:record];
        }
    }
    
    [self.tableView reloadData];
}

- (void)backButtonTapped:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)dateButtonTapped:(UIButton *)sender {
    UIDatePicker *datePicker = [[UIDatePicker alloc] init];
    datePicker.datePickerMode = UIDatePickerModeDate;
    datePicker.date = self.selectedDate;
    datePicker.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
    if (@available(iOS 14.0, *)) {
        datePicker.preferredDatePickerStyle = UIDatePickerStyleInline;
    }

    NSString *spacer = @"\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n";
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:[NSString stringWithFormat:@"选择日期%@", spacer]
                                            message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    
    [alert.view addSubview:datePicker];
    [datePicker mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(alert.view).offset(45);
        make.centerX.equalTo(alert.view);
        make.width.equalTo(alert.view).offset(-20);
    }];

    UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        self.selectedDate = datePicker.date;
        [self updateDateLabel];
        [self loadData];
    }];
    
    [alert addAction:okAction];
    [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];

    [self presentViewController:alert animated:YES completion:nil];
}
#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.records.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Cell"];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"Cell"];
    }
    
    cell.backgroundColor = BackgroundColor();
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    
    // 清除旧视图
    [cell.contentView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    DietRecord *record = self.records[indexPath.row];
    
    // 时间标签
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"];
    NSCalendar *calendar = [NSCalendar currentCalendar];
    if ([calendar isDateInToday:record.mealTime]) {
        formatter.dateFormat = @"今天, HH:mm";
    } else {
        formatter.dateFormat = @"M月d日, HH:mm";
    }
    NSString *timeString = [formatter stringFromDate:record.mealTime];
    
    UILabel *timeLabel = [[UILabel alloc] init];
    timeLabel.text = timeString;
    timeLabel.textColor = [UIColor whiteColor];
    timeLabel.font = [UIFont systemFontOfSize:14];
    [cell.contentView addSubview:timeLabel];
    
    // 容器视图
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = containerColor();
    containerView.layer.cornerRadius = 12;
    [cell.contentView addSubview:containerView];
    
    // 食物图片（如果有）
    UIImageView *foodImageView = nil;
    if (record.foodImage) {
        foodImageView = [[UIImageView alloc] init];
        foodImageView.image = record.foodImage;
        foodImageView.contentMode = UIViewContentModeScaleAspectFill;
        foodImageView.clipsToBounds = YES;
        foodImageView.layer.cornerRadius = 8;
        [containerView addSubview:foodImageView];
    }
    
    // 餐食类型标签
    UILabel *mealTypeLabel = [[UILabel alloc] init];
    mealTypeLabel.text = (record.mealType == MealTypeOne) ? @"正餐" : @"零食";
    mealTypeLabel.textColor = [UIColor whiteColor];
    mealTypeLabel.font = [UIFont systemFontOfSize:16];
    [containerView addSubview:mealTypeLabel];
    
    // 编辑按钮
    UIButton *editButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [editButton setImage:[UIImage systemImageNamed:@"pencil"] forState:UIControlStateNormal];
    editButton.tintColor = [UIColor whiteColor];
    editButton.tag = indexPath.row;
    [editButton addTarget:self action:@selector(editButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:editButton];
    
    // 表情图标（根据食物味道）
    NSString *emoji = @"";
    if (record.foodTaste == FoodTasteDelicious) {
        emoji = @"😋";
    } else if (record.foodTaste == FoodTasteOkay) {
        emoji = @"🙂";
    } else if (record.foodTaste == FoodTasteTerrible) {
        emoji = @"😞";
    }
    
    if (emoji.length > 0) {
        UILabel *emojiLabel = [[UILabel alloc] init];
        emojiLabel.text = emoji;
        emojiLabel.font = [UIFont systemFontOfSize:24];
        [containerView addSubview:emojiLabel];
        
        [emojiLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(editButton.mas_left).offset(-12);
            make.centerY.equalTo(containerView);
        }];
    }
    
    [timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(cell.contentView).offset(50);
        make.top.equalTo(cell.contentView).offset(8);
    }];
    
    [containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(timeLabel.mas_bottom).offset(8);
        make.left.equalTo(cell.contentView).offset(16);
        make.right.equalTo(cell.contentView).offset(-16);
        make.height.equalTo(@60);
        make.bottom.equalTo(cell.contentView).offset(-8);
    }];
    
    if (foodImageView) {
        [foodImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(containerView).offset(16);
            make.centerY.equalTo(containerView);
            make.size.mas_equalTo(CGSizeMake(50, 50));
        }];
        
        [mealTypeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(foodImageView.mas_right).offset(12);
            make.centerY.equalTo(containerView);
        }];
    } else {
        [mealTypeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(containerView).offset(16);
            make.centerY.equalTo(containerView);
        }];
    }
    
    [editButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(containerView).offset(-16);
        make.centerY.equalTo(containerView);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
    return cell;
}

- (void)editButtonTapped:(UIButton *)sender {
    NSInteger index = sender.tag;
    if (index >= self.records.count) {
        return;
    }
    
    DietRecord *record = self.records[index];
    
    // 弹出操作菜单
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:nil
                              message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    
    // 编辑选项
    UIAlertAction *editAction = [UIAlertAction actionWithTitle:@"编辑" 
                                 style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        DietEditViewController *editVC = [[DietEditViewController alloc] init];
        editVC.record = record;
        editVC.completionBlock = ^{
            [self loadData];
        };
        [self.navigationController pushViewController:editVC animated:YES];
    }];
    
    // 删除选项
    UIAlertAction *deleteAction = [UIAlertAction actionWithTitle:@"删除"
    style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
        
        [self executeDirectDelete:record];
    }];
    
    // 取消选项
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"取消" 
                         style:UIAlertActionStyleCancel handler:nil];
    
    [alert addAction:editAction];
    [alert addAction:deleteAction];
    [alert addAction:cancelAction];
    
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)executeDirectDelete:(DietRecord *)record {
    // 1. 从数据库中删除
    BOOL success = [record deleteToDB];
    
    if (success) {
        // 2. 从内存数组移除
        [self.records removeObject:record];
        // 3. 刷新UI
        [self.tableView reloadData];
    } else {
        // 只有失败时才弹窗提醒
        UIAlertController *errorAlert = [UIAlertController alertControllerWithTitle:@"删除失败" message:nil preferredStyle:UIAlertControllerStyleAlert];
        [errorAlert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:errorAlert animated:YES completion:nil];
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 100;
}

- (void) editButtonTappeda:(UIButton *)sender  {
    // 跳转到编辑页面
    ViewController *listVC = [[ViewController alloc] init];
    
    // 确保有导航控制器
    if (self.navigationController) {
        [self.navigationController pushViewController:listVC animated:YES];
    } else {
        // 如果没有导航控制器，创建一个
        UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:listVC];
        navController.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:navController animated:YES completion:nil];
    }
}

@end

