//
//  CollectionViewDemoViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//

/*
 1.UIColelctionView 基础
 - 数据源方法：
    - `numberofScetionsIncollectionView`返回分组数量
    - `collectionView:numberOfItemsInSection` - 返回每个分组的Item数量
    - `collectionVIew:CellForItemAtIndexPath:` -返回cell实例
    - `collectionView:ViewForSupplementaryElementOfKind` - 返回SupplementatyView
 - 代理方法
    - `collectionView:didSelectItemAtIndexPath` -item点击事件
    - ·collectionView:willDispalyCell:forItemAtIndexPath:` -cell即将显示
    - `collectionView:sizeForItemAtIndexPath` - ITem的大小（FlowLayout）
 
 - Cell和SupplementaryView
    - cell：主要显示内容，类似UITableView的Cell
    - SuppleMentaryView：补充视图，如Header，Footer
    - DecorationView：装饰视图，用于布局装饰
 2.UICollectionViewFlowLayout
- 流式布局
    - 默认的布局方式，类似瀑布流
    - 支持水平和垂直的滚动
    - 可以设置Item大小，间距，滚动方向等
- 常用属性
```objc
 layout.itemSize=CGSizeMake(100,100); //Item大小
 layout.minimumLineSpacing =10; //行间距
 layout,minimumInteritemSpacing =10; //列间距
 layout.sectionInset =UIEdgeInsetsMake (10, 10 ,10, 10);//分组内边距
 layout.scrollDicrection =UICollectionViewScrollDirectionVertical;//滚动方向垂直
 ```
 3.自定义Layout
 - 继承 UICollectionViewLayout
 ```objc
 @interface CustomLayout :UICollectionViewLayout
 @end
 ```
 - 必须实现的方法
    - prepareLayout - 准备布局，计算所有Item的属性
    - layoutAtrributesForElementsInRect - 返回指定区域内所有item属性
    - layoutAttributesForItemAtIndexPath： - 返回指定Item属性
    - collectionViewContentSize - 返回内容大小
 
 - 布局属性
    - frame： - Item的位置和大小
    - transform - 变换
    - alpha - 透明度
    - zIndex - 层级
 4.瀑布流布局实现
 - 核心思路
    - 维护每列高度数组
    - 每次添加Item时，选择最短的列
    - 计算Item的位置和大小
 
 */

#import "CollectionViewDemoViewController.h"
#import "CustomCollectionViewCell.h"

@interface CollectionViewDemoViewController ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property(nonatomic,strong)UICollectionView *collectionView;
@property(nonatomic,copy)NSArray<NSString*> *dataArray;
@end

@implementation CollectionViewDemoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"UICOLLECTION VIEW";
    self.view.backgroundColor=[UIColor whiteColor];
    [self setupCollectionView];
    [self loadData];

}
-(void)setupCollectionView{
    
    //Layout的创建
    UICollectionViewFlowLayout *layout=[[UICollectionViewFlowLayout alloc]init];
    layout.itemSize=CGSizeMake(100, 130);
    layout.minimumLineSpacing=10;
    layout.minimumInteritemSpacing=10;
    layout.sectionInset=UIEdgeInsetsMake(10, 10, 10, 10);
    layout.scrollDirection=UICollectionViewScrollDirectionVertical;
    //collectionView的搭建以及cell的注册
    self.collectionView=[[UICollectionView alloc]initWithFrame:self.view.bounds];
    self.collectionView.delegate=self;
    self.collectionView.dataSource=self;
    self.collectionView.backgroundColor=[UIColor whiteColor];
    [self.collectionView registerClass:[CustomCollectionViewCell class] forCellWithReuseIdentifier:@"collectionID"];
    [self.view addSubview:self.collectionView];
    
    
}
-(void)loadData{
    NSMutableArray *array=[NSMutableArray array];
    for (NSInteger i=0; i<50; i++) {
        [array addObject:[NSString stringWithFormat:@"Item %ld",(long)i]];
        
    }
    self.dataArray=array;
    [self.collectionView reloadData];
    
}
#pragma mark-DataSource
-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.dataArray.count;
}
-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath
{
    CustomCollectionViewCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"collectionID" forIndexPath:indexPath];
    NSString *title=self.dataArray[indexPath.row];
    [cell configureWithTitle:title];
    cell.backgroundColor=[UIColor orangeColor];
    return cell;
}


#pragma mark- FlowLayOUt
-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    return CGSizeMake(100, 130);
}
#pragma mark-delegate
-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    NSLog(@"点击了Item： %ld",(long)indexPath.item);
}
@end
