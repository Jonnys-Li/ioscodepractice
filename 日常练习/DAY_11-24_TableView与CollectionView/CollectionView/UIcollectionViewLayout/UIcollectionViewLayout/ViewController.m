#import "ViewController.h"
#import "LBWUICollectionViewCell.h"
#import "LBWUICollectionViewLayout.h"
@interface ViewController () <UICollectionViewDelegate, UICollectionViewDataSource>
@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, copy) NSArray *imgArray;
@end
#define ScreenW [UIScreen mainScreen].bounds.size.width
@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //全新的封装思路：代码块表达式
    // 1. 准备数据源
    self.imgArray = @[@"pic1", @"pic2", @"pic3", @"pic4", @"pic5", @"pic6"];
    // 2. 配置布局参数
    LBWUICollectionViewLayout *layout = ({
        LBWUICollectionViewLayout *layout=  [[LBWUICollectionViewLayout alloc] init];
        layout.itemSize = CGSizeMake(160 , 160);       // 设置每个格子的宽高
        //滚动方向变成水平
        layout.scrollDirection=UICollectionViewScrollDirectionHorizontal;
        CGFloat margin=(ScreenW -160)*0.5;
        layout.sectionInset=UIEdgeInsetsMake(0, margin, 0, margin);
        //设置最小行间距
        layout.minimumLineSpacing=50;
        //设置最小item间距
    //    layout.minimumInteritemSpacing=0;
        layout;
        
    });
    // 3. 实例化 CollectionView (必须先实例化，再进行后续操作)
    self.collectionView=({
        CGRect collectionFrame = CGRectMake(0, 0, self.view.bounds.size.width, 300);
        self.collectionView= [[UICollectionView alloc] initWithFrame:collectionFrame
                                                 collectionViewLayout:layout];
// 4. 设置属性和代理
        self.collectionView.center = self.view.center;
        self.collectionView.backgroundColor = [UIColor lightGrayColor];
        self.collectionView.delegate = self;
        self.collectionView.dataSource = self;
        // 5. 注册 Cell (必须在 dequeue 之前注册)
        [self.collectionView registerClass:[LBWUICollectionViewCell class]
                forCellWithReuseIdentifier:@"cellID"];
        // 6. 添加到视图
        [self.view addSubview:self.collectionView];
       self.collectionView;

    });

    
}




#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.imgArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    LBWUICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cellID"
                                                                           forIndexPath:indexPath];
    
    // 获取图片名称并传递给 cell
    NSString *imageName = self.imgArray[indexPath.item];
    [cell updateCellWithImageName:imageName];
    
    cell.backgroundColor = [UIColor orangeColor]; // 作为兜底背景色
    return cell;
}

@end
