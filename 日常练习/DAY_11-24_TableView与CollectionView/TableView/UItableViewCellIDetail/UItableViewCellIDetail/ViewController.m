//
//  ViewController.m
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import "ViewController.h"
#import "LBWCell.h"
#import "LBWCell2.h"
#import "LBWCell3.h"
#import "LBWModel.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>

@interface ViewController ()<UITableViewDelegate,UITableViewDataSource,UITableViewDataSourcePrefetching>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSMutableArray<LBWModel*> *dataArray;
@property(nonatomic,strong)NSMutableDictionary<NSIndexPath*,NSNumber*>*cachedHeight;
@end

@implementation ViewController
//懒加载
-(NSMutableDictionary*)cachedHeight
{
    if (!_cachedHeight) {
        _cachedHeight=[NSMutableDictionary dictionary];
    }
    return _cachedHeight;
    
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"UITableView";
    [self setupUI];
    [self LoadData];
    

}
-(void)setupUI{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.backgroundColor=[UIColor systemGrayColor];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    [self.view addSubview:self.tableView];
    
    // 注册不同类型的 Cell
    [self.tableView registerClass:[LBWCell class] forCellReuseIdentifier:@"cellID1"];  // 默认类型
    [self.tableView registerClass:[LBWCell2 class] forCellReuseIdentifier:@"cellID2"]; // 图片在左侧
    [self.tableView registerClass:[LBWCell3 class] forCellReuseIdentifier:@"cellID3"];  // 无图片类型
    
}
-(void)LoadData
{
    self.dataArray=[NSMutableArray array];
    for (int i=0; i<20; i++) {
        NSString *title=[NSString stringWithFormat:@"LBW TITLE FOR %ld",(long)(i+1)];
        NSString *subTitle=[NSString stringWithFormat:@"LBW SubTitle For %ld",(long)(i+1)];
        NSString *imgURL=[NSString stringWithFormat:@"https://picsum.photos/200/200?random=%ld",(long)(i+1)];
        
        // 根据索引创建不同类型的 cell
        LBWCellType cellType;
        if (i % 3 == 0) {
            cellType = LBWCellTypeDefault;  // 默认类型（图片在右侧）
        } else if (i % 3 == 1) {
            cellType = LBWCellTypeImageLeft; // 图片在左侧
        } else {
            cellType = LBWCellTypeNoImage;  // 无图片类型
        }
        
        LBWModel *model=[LBWModel ModelWithTitle:title SubTitle:subTitle ImgURL:imgURL CellType:cellType];
        [self.dataArray addObject:model];
    }
    [self.tableView reloadData];
}

#pragma mark- datasource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.dataArray.count;
}

-(UITableViewCell*)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    LBWModel *model=self.dataArray[indexPath.row];
    UITableViewCell *cell;
    NSString *cellIdentifier;
    
    // 根据 model 的 cellType 选择不同的 cell 和 identifier
    switch (model.cellType) {
        case LBWCellTypeDefault:
            cellIdentifier = @"cellID1";
            cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier forIndexPath:indexPath];
            [(LBWCell *)cell CellWithModel:model];
            break;
            
        case LBWCellTypeImageLeft:
            cellIdentifier = @"cellID2";
            cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier forIndexPath:indexPath];
            [(LBWCell2 *)cell CellWithModel:model];
            break;
            
        case LBWCellTypeNoImage:
            cellIdentifier = @"cellID3";
            cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier forIndexPath:indexPath];
            [(LBWCell3 *)cell CellWithModel:model];
            break;
    }
    
    return cell;
}
- (void)tableView:(UITableView *)tableView prefetchRowsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths
{
    NSMutableArray *preurls=[NSMutableArray array];
    for (NSIndexPath *indexPath in indexPaths) {
        if (indexPath.row<self.dataArray.count) {
            LBWModel *model=self.dataArray[indexPath.row];
            // 只预加载有图片的 cell 类型
            if (model.cellType != LBWCellTypeNoImage && model.imgURL.length > 0) {
                NSURL* urls=[NSURL URLWithString:model.imgURL];
                if (urls) {
                    [preurls addObject:urls];
                }
            }
        }
    }
    if (preurls.count > 0) {
        [[SDWebImagePrefetcher sharedImagePrefetcher]prefetchURLs:preurls];
    }
}
#pragma mark-delegate
-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat height=cell.frame.size.height;
    if (!self.cachedHeight[indexPath]) {
        self.cachedHeight[indexPath]=@(height);
        NSLog(@"缓存了第%ld行的高度",(long)indexPath.row);
    }
}

-(CGFloat)tableView:(UITableView *)tableView estimatedHeightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSNumber *CachedHeight=self.cachedHeight[indexPath];
    if (CachedHeight) {
        return CachedHeight.doubleValue;
    }
    return 100;
}

@end
