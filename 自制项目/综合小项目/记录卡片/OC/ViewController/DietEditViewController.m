//
//  DietEditViewController.m
//  OC
//
//  Created by ZJS on 2026/1/6.
//

#import "DietEditViewController.h"
#import "DietTimeCell.h"
#import "MealTypeCell.h"
#import "DietTypeCell.h"
#import "FoodTasteCell.h"
#import "FoodDetailCell.h"
#import <Masonry/Masonry.h>
#import "OCConstants.h"
#import "LKDBHelper.h"

@interface DietEditViewController () <DietTimeCellDelegate, MealTypeCellDelegate, DietTypeCellDelegate, FoodTasteCellDelegate, FoodDetailCellDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate>

@property (nonatomic, strong) UILabel *pageTitle;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;

@property (nonatomic, strong) DietTimeCell *timeCell;
@property (nonatomic, strong) MealTypeCell *mealTypeCell;
@property (nonatomic, strong) DietTypeCell *dietTypeCell;
@property (nonatomic, strong) FoodTasteCell *foodTasteCell;
@property (nonatomic, strong) FoodDetailCell *foodDetailCell;

@property (nonatomic, strong) UIButton *saveButton;
@property (nonatomic, strong) UIView *buttonContainer;

@end

@implementation DietEditViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    [self loadRecordData];
    [self updateSaveButtonState];
}

- (void)setupUI {
    self.view.backgroundColor = BackgroundColor();
    
    // 页面标题
    self.pageTitle = [[UILabel alloc] init];
    self.pageTitle.text = @"编辑饮食详情";
    self.pageTitle.textColor = [UIColor whiteColor];
    self.pageTitle.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    [self.view addSubview:self.pageTitle];
    
    // 返回按钮
    self.backButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [self.backButton setImage:[UIImage systemImageNamed:@"chevron.left"] forState:UIControlStateNormal];
    self.backButton.tintColor = [UIColor whiteColor];
    [self.backButton addTarget:self action:@selector(backButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.backButton];
    
    // ScrollView
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.backgroundColor = [UIColor clearColor];
    self.scrollView.showsVerticalScrollIndicator = YES;
    [self.view addSubview:self.scrollView];
    
    // 内容视图
    self.contentView = [[UIView alloc] init];
    self.contentView.backgroundColor = [UIColor clearColor];
    [self.scrollView addSubview:self.contentView];
    
    // 创建所有Cell
    self.timeCell = [[DietTimeCell alloc] init];
    self.timeCell.delegate = self;
    [self.contentView addSubview:self.timeCell];
    
    self.mealTypeCell = [[MealTypeCell alloc] init];
    self.mealTypeCell.delegate = self;
    [self.contentView addSubview:self.mealTypeCell];
    
    self.dietTypeCell = [[DietTypeCell alloc] init];
    self.dietTypeCell.delegate = self;
    [self.contentView addSubview:self.dietTypeCell];
    
    self.foodTasteCell = [[FoodTasteCell alloc] init];
    self.foodTasteCell.delegate = self;
    [self.contentView addSubview:self.foodTasteCell];
    
    self.foodDetailCell = [[FoodDetailCell alloc] init];
    self.foodDetailCell.delegate = self;
    [self.contentView addSubview:self.foodDetailCell];
    
    // 保存按钮
    self.buttonContainer = [[UIView alloc] init];
    self.buttonContainer.backgroundColor = BackgroundColor();
    [self.view addSubview:self.buttonContainer];
    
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
    [self.backButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.view).offset(16);
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(10);
        make.size.mas_equalTo(CGSizeMake(24, 24));
    }];
    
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

- (void)loadRecordData {
    if (!self.record) {
        return;
    }
    
    // 加载数据到各个Cell
    self.timeCell.selectedDate = self.record.mealTime;
    [self.mealTypeCell setSelectedType:self.record.mealType];
    [self.dietTypeCell setSelectedType:self.record.dietType];
    [self.foodTasteCell setSelectedTaste:self.record.foodTaste];
    self.foodDetailCell.text = self.record.foodDetail ?: @"";
    self.foodDetailCell.foodImage = self.record.foodImage;
}

- (void)backButtonTapped:(UIButton *)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)saveButtonTapped:(UIButton *)sender {
    // 更新记录
    self.record.mealTime = self.timeCell.selectedDate;
    self.record.mealType = self.mealTypeCell.selectedType;
    self.record.dietType = self.dietTypeCell.selectedType;
    self.record.foodTaste = self.foodTasteCell.selectedTaste;
    self.record.foodImage = self.foodDetailCell.foodImage;
    
    // 保存到数据库
    BOOL success = [self.record updateToDB];
    
    if (success) {
        if (self.completionBlock) {
            self.completionBlock();
        }
        [self.navigationController popViewControllerAnimated:YES];
    } else {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"保存失败"
                                                                       message:@"请稍后重试"
                                                                preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil];
        [alert addAction:okAction];
        [self presentViewController:alert animated:YES completion:nil];
    }
}

- (void)updateSaveButtonState {
    BOOL isValid = (self.mealTypeCell.selectedType == MealTypeOne || self.mealTypeCell.selectedType == MealTypeTwo);
    self.saveButton.enabled = isValid;
    
    if (isValid) {
        self.saveButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:1.0];
        self.saveButton.alpha = 1.0;
    } else {
        self.saveButton.backgroundColor = [UIColor colorWithRed:0.85 green:0.65 blue:0.13 alpha:0.4];
        self.saveButton.alpha = 0.6;
    }
}

#pragma mark - Delegates

- (void)dietTimeCell:(DietTimeCell *)cell didSelectTime:(NSDate *)date {
    [self updateTimeCellHeight];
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

- (void)mealTypeCell:(MealTypeCell *)cell didSelectType:(MealType)type {
    [self updateSaveButtonState];
}

- (void)dietTypeCell:(DietTypeCell *)cell didSelectType:(DietType)type {
    // 已通过代理更新
}

- (void)foodTasteCell:(FoodTasteCell *)cell didSelectTaste:(FoodTaste)taste {
    // 已通过代理更新
}

- (void)foodDetailCell:(FoodDetailCell *)cell didChangeText:(NSString *)text {
    self.record.foodDetail = text;
}

- (void)foodDetailCellDidTapCamera:(FoodDetailCell *)cell {
    // 弹出选择菜单：相册或拍照
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"选择图片"
                                                                   message:nil
                                                            preferredStyle:UIAlertControllerStyleActionSheet];
    
    // 相册选项
    UIAlertAction *photoLibraryAction = [UIAlertAction actionWithTitle:@"从相册选择"
                                                                  style:UIAlertActionStyleDefault
                                                                handler:^(UIAlertAction * _Nonnull action) {
        UIImagePickerController *picker = [[UIImagePickerController alloc] init];
        picker.sourceType = UIImagePickerControllerSourceTypePhotoLibrary;
        picker.delegate = self;
        picker.allowsEditing = YES;
        picker.modalPresentationStyle = UIModalPresentationFullScreen;
        [self presentViewController:picker animated:YES completion:nil];
    }];
    
    // 拍照选项
    UIAlertAction *cameraAction = [UIAlertAction actionWithTitle:@"拍照"
                                                            style:UIAlertActionStyleDefault
                                                          handler:^(UIAlertAction * _Nonnull action) {
        if ([UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
            UIImagePickerController *picker = [[UIImagePickerController alloc] init];
            picker.sourceType = UIImagePickerControllerSourceTypeCamera;
            picker.delegate = self;
            picker.allowsEditing = YES;
            picker.modalPresentationStyle = UIModalPresentationFullScreen;
            [self presentViewController:picker animated:YES completion:nil];
        } else {
            UIAlertController *errorAlert = [UIAlertController alertControllerWithTitle:@"提示"
                                                                                message:@"设备不支持拍照"
                                                                         preferredStyle:UIAlertControllerStyleAlert];
            UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil];
            [errorAlert addAction:okAction];
            [self presentViewController:errorAlert animated:YES completion:nil];
        }
    }];
    
    // 如果有图片，添加删除选项
    if (self.record.foodImage) {
        UIAlertAction *deleteAction = [UIAlertAction actionWithTitle:@"删除图片"
                                                                style:UIAlertActionStyleDestructive
                                                              handler:^(UIAlertAction * _Nonnull action) {
            self.record.foodImage = nil;
            self.foodDetailCell.foodImage = nil;
        }];
        [alert addAction:deleteAction];
    }
    
    // 取消选项
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"取消"
                                                            style:UIAlertActionStyleCancel
                                                          handler:nil];
    
    [alert addAction:photoLibraryAction];
    [alert addAction:cameraAction];
    [alert addAction:cancelAction];
    
    // iPad 支持
    if (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad) {
        alert.popoverPresentationController.sourceView = cell;
        alert.popoverPresentationController.sourceRect = cell.bounds;
    }
    
    [self presentViewController:alert animated:YES completion:nil];
}

#pragma mark - UIImagePickerControllerDelegate

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    UIImage *image = info[UIImagePickerControllerEditedImage] ?: info[UIImagePickerControllerOriginalImage];
    
    if (image) {
        // 保存图片到数据模型
        self.record.foodImage = image;
        // 更新Cell显示
        self.foodDetailCell.foodImage = image;
    }
    
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:nil];
}

@end

