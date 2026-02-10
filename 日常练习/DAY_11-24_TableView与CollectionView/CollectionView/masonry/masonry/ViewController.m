#import "ViewController.h"
#import <Masonry/Masonry.h>

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    
    [self setupCollectionView];
}

- (void)setupCollectionView {
    // 1. 设置流水布局 (FlowLayout)
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(100, 100); // 每个正方形 Cell 的大小
    layout.minimumInteritemSpacing = 10;    // 同一行 Cell 之间的间距
    layout.minimumLineSpacing = 10;         // 行与行之间的间距
    layout.sectionInset = UIEdgeInsetsMake(10, 10, 10, 10); // 整个区域的内边距

    // 2. 初始化 CollectionView
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView.backgroundColor = [UIColor systemGray6Color];
    
    // 3. 核心步骤：注册 Cell 类 (系统才知道怎么创建 Cell)
    [self.collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:@"cellID"];
    
    // 4. 设置代理
    self.collectionView.dataSource = self;
    self.collectionView.delegate = self;
    
    [self.view addSubview:self.collectionView];
    
    // 5. Masonry 布局
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(100, 0, 0, 0)); // 距离顶部 100 留出空间
    }];
}

#pragma mark - UICollectionViewDataSource (必须实现的方法)

// 告诉系统一共有多少个 Cell
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 21; // 比如我们想显示 20 个 Cell
}

// 告诉系统每个 Cell 长什么样
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cellID" forIndexPath:indexPath];
    
    // 给 Cell 随便设个颜色，方便观察
    cell.backgroundColor = [UIColor systemBlueColor];
    cell.layer.cornerRadius = 8;
    
    return cell;
}

@end
