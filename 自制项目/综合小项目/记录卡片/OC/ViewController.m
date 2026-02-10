//
//  ViewController.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "ViewController.h"
#import "DietTimeCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"
#import "MealTypeCell.h"
#import "DietListViewController.h"
#import <UIKit/UIKit.h>
#import "DietTypeCell.h"
#import "FoodTasteCell.h"
#import "FoodDetailCell.h"
#import "DietRecord.h"
#import "LKDBHelper.h"

@interface ViewController () <DietTimeCellDelegate, MealTypeCellDelegate, DietTypeCellDelegate, FoodTasteCellDelegate, FoodDetailCellDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) UILabel *pageTitle;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;

@property (nonatomic, strong) DietTimeCell *timeCell;
@property (nonatomic, strong) MealTypeCell *mealTypeCell;
@property (nonatomic, strong) DietTypeCell *dietTypeCell;
@property (nonatomic, strong) FoodTasteCell *foodTasteCell;
@property (nonatomic, strong) FoodDetailCell *foodDetailCell;

@property (nonatomic, strong) UIButton *saveButton;
@property (nonatomic, strong) UIView *buttonContainer;

@property (nonatomic, strong) DietRecord *currentRecord;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // 初始化数据模型
    self.currentRecord = [[DietRecord alloc] init];
    
    [self setupUI];
    [self updateSaveButtonState];
}

- (void)setupUI {
    // 设置背景色（深色主题）
    self.view.backgroundColor = BackgroundColor();
    
    //创建页面标题
    self.pageTitle = [[UILabel alloc] init];
    self.pageTitle.text = @"饮食详情";
    self.pageTitle.textColor = [UIColor whiteColor];
    self.pageTitle.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    [self.view addSubview:self.pageTitle];
    
    
    // 创建ScrollView
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.backgroundColor = [UIColor clearColor];
    self.scrollView.showsVerticalScrollIndicator = YES;
    [self.view addSubview:self.scrollView];
    
    // 创建内容视图
    self.contentView = [[UIView alloc] init];
    self.contentView.backgroundColor = [UIColor clearColor];
    [self.scrollView addSubview:self.contentView];
    
    // 创建时间选择Cell
    self.timeCell = [[DietTimeCell alloc] init];
    self.timeCell.delegate = self;
    [self.contentView addSubview:self.timeCell];
    
    // 创建餐食类型选择Cell
    self.mealTypeCell = [[MealTypeCell alloc] init];
    self.mealTypeCell.delegate = self;
    [self.contentView addSubview:self.mealTypeCell];
    
    // 创建饮食类型选择Cell
    self.dietTypeCell = [[DietTypeCell alloc] init];
    self.dietTypeCell.delegate = self;
    [self.contentView addSubview:self.dietTypeCell];
    
    // 创建食物味道选择Cell
    self.foodTasteCell = [[FoodTasteCell alloc] init];
    self.foodTasteCell.delegate = self;
    [self.contentView addSubview:self.foodTasteCell];
    
    // 创建添加食物详情Cell
    self.foodDetailCell = [[FoodDetailCell alloc] init];
    self.foodDetailCell.delegate = self;
    [self.contentView addSubview:self.foodDetailCell];
    
    // 创建保存按钮容器
    self.buttonContainer = [[UIView alloc] init];
    self.buttonContainer.backgroundColor = BackgroundColor();
    [self.view addSubview:self.buttonContainer];
    
    // 创建保存按钮
    self.saveButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.saveButton setTitle:@"保存" forState:UIControlStateNormal];
    [self.saveButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    self.saveButton.titleLabel.font = [UIFont systemFontOfSize:18 weight:UIFontWeightSemibold];
    self.saveButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:1.0];
    self.saveButton.layer.cornerRadius = 12;
    [self.saveButton addTarget:self action:@selector(saveButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.buttonContainer addSubview:self.saveButton];
    
    [self setupConstraints];
}

- (void)setupConstraints {
    [self.pageTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(20);
        make.centerX.equalTo(self.view);
    }];
    
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.pageTitle.mas_bottom).offset(10);
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.buttonContainer.mas_top);
    }];
    
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.scrollView);
        make.bottom.equalTo(self.foodDetailCell.mas_bottom).offset(20);
    }];
    
    [self.timeCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.contentView).offset(20);
        make.height.equalTo(@66);
    }];
    
    [self.mealTypeCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.timeCell.mas_bottom).offset(16);
        make.height.equalTo(@([self.mealTypeCell cellHeight]));
    }];
    
    [self.dietTypeCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.mealTypeCell.mas_bottom).offset(16);
        make.height.equalTo(@([self.dietTypeCell cellHeight]));
    }];
    
    [self.foodTasteCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.dietTypeCell.mas_bottom).offset(16);
        make.height.equalTo(@([self.foodTasteCell cellHeight]));
    }];
    
    [self.foodDetailCell mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.contentView);
        make.top.equalTo(self.foodTasteCell.mas_bottom).offset(16);
        make.height.equalTo(@([self.foodDetailCell cellHeight]));
    }];
    
    [self.buttonContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        make.height.equalTo(@80);
    }];
    
    [self.saveButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.buttonContainer).offset(12);
        make.left.right.equalTo(self.buttonContainer).insets(UIEdgeInsetsMake(0, 16, 0, 16));
        make.height.equalTo(@50);
    }];
}


- (void)updateTimeCellHeight {
    CGFloat newHeight = [self.timeCell cellHeight];
    
    [self.timeCell mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@(newHeight));
    }];
    
    [UIView animateWithDuration:0.3 animations:^{
        [self.view layoutIfNeeded];
    }];
}


- (void)dietTimeCell:(DietTimeCell *)cell didSelectTime:(NSDate *)date {
    [self updateTimeCellHeight];
    self.currentRecord.mealTime = date;
}

#pragma mark - MealTypeCellDelegate

- (void)mealTypeCell:(MealTypeCell *)cell didSelectType:(MealType)type {
    self.currentRecord.mealType = type;
    [self updateSaveButtonState];
}

#pragma mark - DietTypeCellDelegate

- (void)dietTypeCell:(DietTypeCell *)cell didSelectType:(DietType)type {
    self.currentRecord.dietType = type;
}

#pragma mark - FoodTasteCellDelegate

- (void)foodTasteCell:(FoodTasteCell *)cell didSelectTaste:(FoodTaste)taste {
    self.currentRecord.foodTaste = taste;
}

#pragma mark - FoodDetailCellDelegate

- (void)foodDetailCell:(FoodDetailCell *)cell didChangeText:(NSString *)text {
    self.currentRecord.foodDetail = text;
}

- (void)foodDetailCellDidTapCamera:(FoodDetailCell *)cell {
    // 弹出选择菜单：相册或拍照
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"选择图片"
                    message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    
    // 相册选项
    UIAlertAction *photoLibraryAction = [UIAlertAction actionWithTitle:@"从相册选择"
        style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        UIImagePickerController *picker = [[UIImagePickerController alloc] init];
        picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
        picker.delegate = self;
        picker.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:picker animated:YES completion:nil];
    }];
    
    
    // 删除选项
    if (self.currentRecord.foodImage) {
        UIAlertAction *deleteAction = [UIAlertAction actionWithTitle:@"删除图片"
        style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
            self.currentRecord.foodImage = nil;
            self.foodDetailCell.foodImage = nil;
        }];
        [alert addAction:deleteAction];
    }
    
    // 取消选项
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"取消"
                            style:UIAlertActionStyleCancel handler:nil];
    
    [alert addAction:photoLibraryAction];
    [alert addAction:cancelAction];
    
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - Save Button

- (void)updateSaveButtonState {
    BOOL isValid = (self.currentRecord.mealType == MealTypeOne || self.currentRecord.mealType == MealTypeTwo);
    
    self.saveButton.enabled = isValid;
    
    if (isValid) {
        self.saveButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:1.0];
        self.saveButton.alpha = 1.0;
    } else {
        self.saveButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:0.4];
        self.saveButton.alpha = 0.6;
    }
}

- (void)saveButtonTapped:(UIButton *)sender {
    if (!sender.enabled) {
        return;
    }
    
    NSLog(@"开始保存数据...");
    
    // 保存数据到数据库
    LKDBHelper *helper = [LKDBHelper getUsingLKDBHelper];
    
    // 确保表已创建
    [helper getTableCreatedWithClass:[DietRecord class]];
    
    // 保存记录
    BOOL success = [self.currentRecord saveToDB];
    
    NSLog(@"保存结果: %@", success ? @"成功" : @"失败");
    
    if (success) {
        // 跳转到列表页面
        DietListViewController *listVC = [[DietListViewController alloc] init];
        
        // 确保有导航控制器
        if (self.navigationController) {
            [self.navigationController pushViewController:listVC animated:YES];
        } else {
            // 如果没有导航控制器，创建一个
            UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:listVC];
            navController.modalPresentationStyle = UIModalPresentationFullScreen;
            [self presentViewController:navController animated:YES completion:nil];
        }
    } else {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"保存失败"
                                                                       message:@"请稍后重试"
                                                                preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil];
        [alert addAction:okAction];
        [self presentViewController:alert animated:YES completion:nil];
    }
}

#pragma mark - UIImagePickerControllerDelegate

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    UIImage *image = info[UIImagePickerControllerEditedImage] ?: info[UIImagePickerControllerOriginalImage];
    
    if (image) {
        // 保存图片到数据模型
        self.currentRecord.foodImage = image;
        // 更新Cell显示
        self.foodDetailCell.foodImage = image;
    }
    
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

@end
