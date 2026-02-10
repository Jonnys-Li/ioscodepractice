//
//  VedioViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import "VedioViewController.h"
#import "GTVedioCollectionViewCell.h"
#import "GTvedioItem.h"
#import <Masonry/Masonry.h>
#import <MJRefresh/MJRefresh.h>
#import <YYModel/YYModel.h>
#import <AVFoundation/AVFoundation.h>
#import <AVKit/AVKit.h>

@interface VedioViewController ()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property(nonatomic,strong)UICollectionView *collectionView;
@property(nonatomic,strong)NSMutableArray<GTVedioItem*>*dataArray;
@end

@implementation VedioViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.dataArray=[NSMutableArray array];
    //setupSubView会在BaseViewController和viewDidload中自动调用
    [self.collectionView.mj_header beginRefreshing];
    // Do any additional setup after loading the view.
}
-(void)loadData
{
    //获取本地JSON文件路径
    NSString *path=[[NSBundle mainBundle]pathForResource:@"video" ofType:@"json"];
    NSData *data=[NSData dataWithContentsOfFile:path];
    
    if (data) {
        //使用YYModel将JSON数组解析为对象数组
        NSArray *dictArray=[NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableContainers error:nil];
        NSArray<GTVedioItem *> *items=[NSArray yy_modelArrayWithClass:[GTVedioItem class] json:dictArray];
        
        //更新数据源
        [self.dataArray removeAllObjects];
        [self.dataArray addObjectsFromArray:items];
    }
    //刷新UI
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.collectionView reloadData];
        if (self.collectionView.mj_header.isRefreshing) {
            [self.collectionView.mj_header endRefreshing];
        }
    });
}
-(void)setupSubviews
{
    //创建布局
    UICollectionViewFlowLayout *layout=[[UICollectionViewFlowLayout alloc]init];
    layout.itemSize=CGSizeMake((self.view .bounds.size.width-30)/2,200);
    layout.minimumLineSpacing=10;
    layout.sectionInset=UIEdgeInsetsMake(10, 10, 10, 10);
    //创建CollectionView
    self.collectionView=[[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
    
    self.collectionView.delegate=self;
    self.collectionView.dataSource=self;
    self.collectionView.backgroundColor=[UIColor whiteColor];
    
    //注册Cell
    [self.collectionView registerClass:[GTVedioCollectionViewCell class] forCellWithReuseIdentifier:@"VideoCell"];
    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.edges.equalTo(self.view);
    }];
    
    [self setupRefresh];
}


-(void)setupRefresh {
    __weak typeof (self)weakSelf = self;
    MJRefreshNormalHeader *header = [MJRefreshNormalHeader headerWithRefreshingBlock:^{
        //因为代码是一段同步操作，所以不用__strong 也可以
        [weakSelf loadData];
    }];
    header.automaticallyChangeAlpha = YES;
    // 隐藏时间标签
    header.lastUpdatedTimeLabel.hidden = YES;
    // 隐藏状态标签 (如: 下拉可以刷新)
    header.stateLabel.hidden = NO;
    self.collectionView.mj_header = header;
}
#pragma mark-UICollectionViewDataSource
-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.dataArray.count;
}
- ( UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    GTVedioCollectionViewCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"VideoCell" forIndexPath:indexPath];
    if (indexPath.item<self.dataArray.count) {
        GTVedioItem *item=self.dataArray[indexPath.item];
        [cell layoutWithModel:item];
    }
    return cell;
}
#pragma mark-UIColltionViewDelegateFlowLayout
-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat width=(self.view.bounds.size.width-30)/2;
    return CGSizeMake(width, 200);
}
#pragma mark - UICollectionViewDelegate

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    // 1. 获取点击的数据模型
    GTVedioItem *item = self.dataArray[indexPath.item];
    NSURL *videoURL = [NSURL URLWithString:item.url];
    
    // 2. 创建播放器
    AVPlayer *player = [AVPlayer playerWithURL:videoURL];
    
    // 3. 创建播放器控制器
    AVPlayerViewController *playerVC = [[AVPlayerViewController alloc] init];
    playerVC.player = player;
    
    // 4. 跳转并自动播放
    [self presentViewController:playerVC animated:YES completion:^{
        [player play];
    }];
}
@end
