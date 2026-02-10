//
//  FoodImagesTableView.m
//  blank
//
//  Created by zjs on 2025/12/23.
//

#import "FoodImagesTableView.h"
#import "FoodCardCell.h"
#import <Masonry/Masonry.h>
#import <CHTCollectionViewWaterfallLayout/CHTCollectionViewWaterfallLayout.h>

//UICollectionView
@interface FoodImagesTableView () <UICollectionViewDataSource, UICollectionViewDelegate,CHTCollectionViewDelegateWaterfallLayout>

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *mealTypes;

@end

@implementation FoodImagesTableView

- (instancetype)init {
    return [self initWithFrame:CGRectZero];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.mealTypes = @[@"All", @"Breakfast", @"Lunch", @"Dinner", @"Snack"];
        self.currentMealTypeIndex = 1; // 默认选择 Breakfast
        [self setupCollectionView];
    }
    return self;
}

- (void)setupCollectionView {

    // 在 setupCollectionView 中
    CHTCollectionViewWaterfallLayout *layout = [[CHTCollectionViewWaterfallLayout alloc] init];
    layout.columnCount = 2;
    layout.minimumColumnSpacing = 12;
    layout.minimumInteritemSpacing = 12;
    //创建collectionView
    self.collectionView=[[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
     self.collectionView.delegate=self;
     self.collectionView.dataSource=self;
     self.collectionView.backgroundColor=[UIColor whiteColor];
     self.collectionView.scrollEnabled=NO;
     [self.collectionView registerClass:[FoodCardCell class]forCellWithReuseIdentifier:@"FoodCardCell"];
     [self addSubview:self.collectionView];
     
    
    
//    // 禁用内部滚动，由外部ScrollView处理滚动
//    self.tableView.scrollEnabled = NO;
//    [self.tableView registerClass:[FoodCardCell class] forCellReuseIdentifier:@"FoodCardCell"];
//    [self addSubview:self.tableView];
    
    // 设置tableView约束
    // ========== Masonry 方式 ==========
//    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.top.leading.trailing.bottom.equalTo(self);
//    }];
     // 设置约束
     [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
         make.top.leading.trailing.bottom.equalTo(self);
     }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.tableView.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
        [self.tableView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.tableView.bottomAnchor constraintEqualToAnchor:self.bottomAnchor]
    ]];
    */
}

- (void)updateMealTypeIndex:(NSInteger)index {
    self.currentMealTypeIndex = index;
    NSLog(@"FoodImagesTableView切换到餐点类型: %@ (index: %ld)", self.mealTypes[index], (long)index);
    [self.collectionView reloadData];
    // 延迟更新高度，确保 tableView 已经完成布局
      dispatch_async(dispatch_get_main_queue(), ^{
          [self updateCollectionViewHeight];
      });
}

- (void)reloadData {
    [self.collectionView reloadData];
    // 延迟更新高度，确保 tableView 已经完成布局
       dispatch_async(dispatch_get_main_queue(), ^{
           [self updateCollectionViewHeight];
       });
}

- (void)setContentInset:(UIEdgeInsets)contentInset {
    self.collectionView.contentInset = contentInset;
    self.collectionView.scrollIndicatorInsets = contentInset;
}

- (void)updateCollectionViewHeight {
    // 确保在主线程执行
    if (![NSThread isMainThread]) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self updateCollectionViewHeight];
        });
        return;
    }
    
    // 先让 tableView 布局，获取实际内容高度
    [self.collectionView layoutIfNeeded];
    
    // 使用 contentSize 获取实际高度（包括所有 cell 和间距）
    CGFloat totalHeight = self.collectionView.contentSize.height;
    
    // 如果 contentSize 还没有计算出来，使用估算值
    if (totalHeight <= 0) {
        NSInteger itemCount = [self imageNamesForCurrentMealType].count;
        NSInteger columns=2;
        NSInteger rows=(itemCount +columns -1)/columns;
        
        CGFloat estimatedItemHeight=200;
        CGFloat lineSpacing=12;
        totalHeight=rows * estimatedItemHeight +(rows>0 ? (rows -1)*lineSpacing:0);
    }
    
    // 确保最小高度
    if (totalHeight < 0) {
        totalHeight = 0;
    }
    [self.collectionView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@(totalHeight));
        
    }];
    [self setNeedsLayout];
    [self layoutIfNeeded];
//    NSLog(@"updateTableViewHeight: rowCount=%ld, contentSize.height=%.1f, calculatedHeight=%.1f",
//          (long)[self.tableView numberOfRowsInSection:0],
//          self.tableView.contentSize.height,
//          totalHeight);
    
    // 更新tableView的高度约束
    // ========== Masonry 方式 ==========
    [self.collectionView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(@(totalHeight));
    }];
    
    // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
    /*
    BOOL foundConstraint = NO;
    for (NSLayoutConstraint *constraint in self.tableView.constraints) {
        if (constraint.firstAttribute == NSLayoutAttributeHeight && constraint.firstItem == self.tableView) {
            constraint.constant = totalHeight;
            foundConstraint = YES;
            break;
        }
    }
    
    // 如果没有找到高度约束，添加一个
    if (!foundConstraint && totalHeight >= 0) {
        NSLayoutConstraint *heightConstraint = [self.tableView.heightAnchor constraintEqualToConstant:totalHeight];
        heightConstraint.active = YES;
    }
    */
    
    // 更新布局
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
    // 延迟再次更新，确保 contentSize 已经计算完成
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.collectionView.contentSize.height > 0) {
            CGFloat actualHeight = self.collectionView.contentSize.height;
            // ========== Masonry 方式 ==========
            [self.collectionView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.equalTo(@(actualHeight));
            }];
            
            // ========== 原来的 NSLayoutConstraint 方式（已注释） ==========
            /*
            for (NSLayoutConstraint *constraint in self.tableView.constraints) {
                if (constraint.firstAttribute == NSLayoutAttributeHeight && constraint.firstItem == self.tableView) {
                    if (constraint.constant != actualHeight) {
                        constraint.constant = actualHeight;
                        [self setNeedsLayout];
                        [self layoutIfNeeded];
                    }
                    break;
                }
            }
            */
            
            [self setNeedsLayout];
            [self layoutIfNeeded];
        }
    });
}

#pragma mark - UITableViewDataSource

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    NSInteger count=[self imageNamesForCurrentMealType].count;
    return  count;
}
-(NSInteger)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout columnCountForSection:(NSInteger)section{
    return  2;
}

-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath
{
    FoodCardCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"FoodCardCell" forIndexPath:indexPath];
    NSArray *imageNames=[self imageNamesForCurrentMealType];
    NSInteger totalItems=[self collectionView:collectionView numberOfItemsInSection:0];
    if(indexPath.item < imageNames.count)
    {
        NSString *imageName=imageNames[indexPath.item];
        NSString *mealTypeName=self.mealTypes[self.currentMealTypeIndex];
        NSString *title=[NSString stringWithFormat:@"%@ -项目 %ld",mealTypeName,(long)indexPath.item +1];
        
        
        //生成时间
        NSDateFormatter *formatter= [[NSDateFormatter alloc]init];
        formatter.dateFormat=@"hh:mm a";
        NSDate *baseTime=[NSDate date];
        NSDate *itemTime=[baseTime dateByAddingTimeInterval:-(totalItems - indexPath.item)*60];
        NSString *timeString= [formatter stringFromDate:itemTime];
        // 网格布局中，通常不需要 isFirstRow/isLastRow
         // 但保留以兼容现有代码
         NSInteger columns = 2;
         BOOL isFirstRow = (indexPath.item < columns);
         BOOL isLastRow = (indexPath.item >= totalItems - columns);
        [cell configureWithImage:nil title:title progress:0.01 time:timeString isFirstRow:isFirstRow isLastRow:isLastRow];
        CGFloat delay=indexPath.item *0.3;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self simulateLoadingProgressForCell:cell
                                        imageName:imageName
                                            title:title
                                        cellIndex:indexPath.item
                                              time:timeString
                                        isFirstRow:isFirstRow
                                        isLastRow:isLastRow];
        });
    }
    return cell;
}




#pragma mark - Private Methods

// 根据当前选中的餐点类型返回对应的图片名称数组
- (NSArray<NSString *> *)imageNamesForCurrentMealType {
    NSString *mealTypeName = self.mealTypes[self.currentMealTypeIndex];
    
    // 根据餐点类型返回对应的图片名称
    // 如果asset中有对应名称的图片，使用对应名称；否则使用通用的food图片
    NSMutableArray *imageNames = [NSMutableArray array];
    
    // 为每个餐点类型生成图片名称列表
    // 支持多种命名方式：
    // 1. 直接使用餐点类型名称（小写）：breakfast, lunch, dinner, snack
    // 2. 使用food_前缀：food_breakfast, food_lunch等
    // 3. 使用数字后缀：food_1, food_2等
    // 4. 如果都找不到，使用通用的food图片
    
    NSString *baseImageName = [mealTypeName lowercaseString];
    if ([baseImageName isEqualToString:@"all"]) {
        baseImageName = @"food"; // All类型使用food作为基础名称
    }
    
    // 尝试不同的图片命名方式
    NSInteger imageCount = 6; // 每个餐点类型显示6张图片
    
    for (NSInteger i = 1; i <= imageCount; i++) {
        // 尝试多种命名方式
        NSArray *possibleNames = @[
            [NSString stringWithFormat:@"%@_%ld", baseImageName, (long)i],  // breakfast_1, lunch_1等
            [NSString stringWithFormat:@"food_%@_%ld", baseImageName, (long)i],  // food_breakfast_1等
            [NSString stringWithFormat:@"%@", baseImageName],  // breakfast, lunch等
            [NSString stringWithFormat:@"food_%ld", (long)i],  // food_1, food_2等
            @"food"  // 默认使用food
        ];
        
        BOOL found = NO;
        for (NSString *name in possibleNames) {
            UIImage *testImage = [UIImage imageNamed:name];
            if (testImage) {
                [imageNames addObject:name];
                found = YES;
                break;
            }
        }
        
        // 如果所有命名方式都找不到，使用默认的food图片
        if (!found) {
            [imageNames addObject:@"food"];
        }
    }
    
    return imageNames;
}
// 在 FoodImagesTableView.m 中添加 UITableViewDelegate 方法
#pragma mark - UICollectionViewDelegateFlowLayout
//没有使用瀑布流的效果
- (CGSize)collectionView:(UICollectionView *)collectionView
                   layout:(UICollectionViewLayout *)collectionViewLayout
   sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    // 计算每个 cell 的尺寸（两列排布）
    CGFloat collectionViewWidth = collectionView.bounds.size.width;
    CGFloat spacing = 12;
    CGFloat itemWidth = (collectionViewWidth - spacing) / 2.0; // 两列，减去间距
    
    // 根据内容动态计算高度
    CGFloat imageHeight = itemWidth * 0.75; // 图片高度（4:3 比例）
    CGFloat titleHeight = 40; // 标题高度
    CGFloat detailHeight = 20; // 详情高度
    CGFloat padding = 24; // 上下内边距 (12 * 2)
    CGFloat title_spacing = 8; // 标题和详情之间的间距
    
    CGFloat itemHeight = imageHeight + titleHeight + detailHeight + padding + title_spacing;
    
    // 可以根据不同的 item 返回不同的高度
    NSArray *imageNames = [self imageNamesForCurrentMealType];
    if (indexPath.item < imageNames.count) {
        NSString *mealTypeName = self.mealTypes[self.currentMealTypeIndex];
        NSString *title = [NSString stringWithFormat:@"%@ -项目 %ld", mealTypeName, (long)indexPath.item + 1];
        
        // 如果标题较长，增加高度
        if (title.length > 15) {
            itemHeight += 20; // 多一行文字的高度
        }
    }
    
    return CGSizeMake(itemWidth, itemHeight);
}
//使用瀑布流
//- (CGSize)collectionView:(UICollectionView *)collectionView
//                   layout:(UICollectionViewLayout *)collectionViewLayout
//   sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
//    CGFloat collectionViewWidth = collectionView.bounds.size.width;
//    CGFloat spacing = 12;
//    CGFloat itemWidth = (collectionViewWidth - spacing) / 2.0;
//    
//    // 基础高度
//    CGFloat padding = 24;
//    CGFloat titleHeight = 40;
//    CGFloat detailHeight = 20;
//    CGFloat titile_spacing = 8;
//    CGFloat baseTextHeight = titleHeight + detailHeight + titile_spacing;
//    
//    // 创建明显的高度差异
//    NSInteger itemIndex = indexPath.item;
//    
//    // 使用索引创建5种不同的高度模式
//    CGFloat imageHeight;
//    CGFloat extraTextHeight = 0;
//    
//    NSInteger pattern = itemIndex % 5;
//    switch (pattern) {
//        case 0:
//            // 最短：小图片
//            imageHeight = itemWidth * 0.5;
//            break;
//        case 1:
//            // 短：标准图片
//            imageHeight = itemWidth * 0.65;
//            break;
//        case 2:
//            // 中等：标准图片 + 额外文字
//            imageHeight = itemWidth * 0.75;
//            extraTextHeight = 20;
//            break;
//        case 3:
//            // 长：大图片
//            imageHeight = itemWidth * 0.9;
//            break;
//        case 4:
//            // 最长：大图片 + 额外文字
//            imageHeight = itemWidth * 1.0;
//            extraTextHeight = 30;
//            break;
//        default:
//            imageHeight = itemWidth * 0.75;
//            break;
//    }
//    
//    CGFloat itemHeight = imageHeight + baseTextHeight + padding + extraTextHeight;
//    
//    return CGSizeMake(itemWidth, itemHeight);
//}
// 模拟加载进度的方法
- (void)simulateLoadingProgressForCell:(FoodCardCell *)cell
                              imageName:(NSString *)imageName
                                  title:(NSString *)title
                              cellIndex:(NSInteger)index
                                    time:(NSString *)time
                              isFirstRow:(BOOL)isFirstRow
                              isLastRow:(BOOL)isLastRow {
    // 确保进度覆盖层显示
    cell.progressOverlay.hidden = NO;
    cell.progressOverlay.alpha = 1.0;
    // 模拟加载进度：从1% -> 100%
    __block CGFloat progress = 0.01;
    __block NSTimer *progressTimer = nil;
    
    progressTimer = [NSTimer scheduledTimerWithTimeInterval:0.05 repeats:YES block:^(NSTimer * _Nonnull timer) {
        progress += 0.05; // 每次增加5%
        
        if (progress >= 1.0) {
            progress = 1.0;
            [timer invalidate];
            progressTimer = nil;
            
            // 加载完成，显示图片并隐藏进度
            UIImage *image = [UIImage imageNamed:imageName];
            if (image == nil) {
                NSLog(@"警告：找不到名为 '%@' 的图片！使用默认food图片", imageName);
                image = [UIImage imageNamed:@"food"];
            }
            
            // 调整图片大小
            UIImage *finalImage = image;
            if (image) {
                CGSize itemSize = CGSizeMake(80, 80);
                UIGraphicsBeginImageContextWithOptions(itemSize, NO, 0.0);
                CGRect imageRect = CGRectMake(0.0, 0.0, itemSize.width, itemSize.height);
                [image drawInRect:imageRect];
                finalImage = UIGraphicsGetImageFromCurrentImageContext();
                UIGraphicsEndImageContext();
            }
            
            // 更新cell，隐藏进度
            [cell configureWithImage:finalImage title:title progress:0.0 time:time isFirstRow:isFirstRow isLastRow:isLastRow];
            cell.progressOverlay.hidden = YES;
            
            NSLog(@"✅ 图片加载完成: %@, row: %ld", imageName, (long)index);
        } else {
            // 更新进度
            [cell configureWithImage:nil title:title progress:progress time:time isFirstRow:isFirstRow isLastRow:isLastRow];
        }
    }];
    
    // 将timer添加到当前运行循环
    [[NSRunLoop currentRunLoop] addTimer:progressTimer forMode:NSRunLoopCommonModes];
}


- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 12; // 卡片之间的间距
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    UIView *footerView = [[UIView alloc] init];
    footerView.backgroundColor = [UIColor clearColor];
    return footerView;
}

// 确保最后一张卡片有足够的底部间距
- (CGFloat)collectionView:(UICollectionView *)collectionView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return UICollectionViewLayoutAutomaticDimension;
}
@end

