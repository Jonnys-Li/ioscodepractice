//
//  ViewController.m
//  FlowLayOut
//
//  Created by zjs on 2026/1/30.
//

#import "ViewController.h"
#import "WaterfallLayout.h"
#import "WaterfallCell.h"

@interface ViewController () <UICollectionViewDataSource, WaterfallLayoutDelegate>

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray<NSNumber *> *itemHeights; // 存储每个 item 的高度
@property (nonatomic, strong) NSArray<UIColor *> *itemColors; // 存储每个 item 的颜色

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.title = @"瀑布流布局";
    
    // 初始化示例数据
    [self setupData];
    
    // 创建瀑布流布局
    WaterfallLayout *layout = [[WaterfallLayout alloc] init];
    layout.delegate = self;
    
    // 创建 CollectionView
    self.collectionView = [[UICollectionView alloc] initWithFrame:self.view.bounds collectionViewLayout:layout];
    self.collectionView.backgroundColor = [UIColor systemBackgroundColor];
    self.collectionView.dataSource = self;
    [self.collectionView registerClass:[WaterfallCell class] forCellWithReuseIdentifier:@"WaterfallCell"];
    [self.view addSubview:self.collectionView];
    
    // 设置自动布局
    self.collectionView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [self.collectionView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.collectionView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.collectionView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.collectionView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];
}

- (void)setupData {
    // 生成随机高度和颜色
    NSMutableArray<NSNumber *> *heights = [NSMutableArray array];
    NSMutableArray<UIColor *> *colors = [NSMutableArray array];
    
    NSArray<UIColor *> *colorPalette = @[
        [UIColor systemRedColor],
        [UIColor systemBlueColor],
        [UIColor systemGreenColor],
        [UIColor systemOrangeColor],
        [UIColor systemPurpleColor],
        [UIColor systemPinkColor],
        [UIColor systemTealColor],
        [UIColor systemIndigoColor]
    ];
    
    for (NSInteger i = 0; i < 30; i++) {
        // 随机高度：150-300
        CGFloat height = 150 + arc4random_uniform(150);
        [heights addObject:@(height)];
        
        // 随机颜色
        UIColor *color = colorPalette[arc4random_uniform((uint32_t)colorPalette.count)];
        [colors addObject:color];
    }
    
    self.itemHeights = [heights copy];
    self.itemColors = [colors copy];
}

#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.itemHeights.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    WaterfallCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"WaterfallCell" forIndexPath:indexPath];
    
    NSString *title = [NSString stringWithFormat:@"Item %ld", (long)indexPath.item];
    UIColor *color = self.itemColors[indexPath.item];
    
    [cell configureWithTitle:title color:color];
    
    return cell;
}

#pragma mark - WaterfallLayoutDelegate

- (CGFloat)waterfallLayout:(UICollectionViewLayout *)layout heightForItemAtIndexPath:(NSIndexPath *)indexPath {
    return [self.itemHeights[indexPath.item] doubleValue];
}

- (NSInteger)numberOfColumnsInWaterfallLayout:(UICollectionViewLayout *)layout {
    return 2; // 2 列
}

- (CGFloat)columnSpacingInWaterfallLayout:(UICollectionViewLayout *)layout {
    return 10; // 列间距 10
}

- (CGFloat)rowSpacingInWaterfallLayout:(UICollectionViewLayout *)layout {
    return 10; // 行间距 10
}

- (UIEdgeInsets)edgeInsetsInWaterfallLayout:(UICollectionViewLayout *)layout {
    return UIEdgeInsetsMake(10, 10, 10, 10); // 内边距
}

@end
