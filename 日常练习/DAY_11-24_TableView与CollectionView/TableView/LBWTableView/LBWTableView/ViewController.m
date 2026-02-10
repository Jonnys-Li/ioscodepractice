//
//  ViewController.m
//  LBWTableView
//
//  Created by zjs on 2026/2/2.
//

#import "ViewController.h"
#import "LBWModel.h"
#import "LBWCellMIX.h"
#import "LBWCellTXT.h"
#import "LBWCellTIMG.h"
#import<Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>
@interface ViewController ()<UITableViewDelegate,UITableViewDataSource,UITableViewDataSourcePrefetching>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSMutableArray *dataArray;
@property(nonatomic,strong)NSMutableDictionary<NSIndexPath* ,NSNumber*>*cachedHeight;
@end

@implementation ViewController
-(NSMutableDictionary*)cachedHeight{
    if (!_cachedHeight) {
        _cachedHeight=[NSMutableDictionary dictionary];
    }
    return _cachedHeight;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    [self LoadData];
}
-(void)setupUI
{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    [self.view addSubview:self.tableView];
    [self.tableView registerClass:[LBWCellTXT class] forCellReuseIdentifier:@"cellTXT"];
    [self.tableView registerClass:[LBWCellTIMG class] forCellReuseIdentifier:@"cellIMG"];
    [self.tableView registerClass:[LBWCellMIX class] forCellReuseIdentifier:@"cellMIX"];
}
-(void)LoadData
{
    self.dataArray=[NSMutableArray array];
    for (int i=0; i<20; i++) {
        NSString *title=[NSString stringWithFormat:@" WO SHI TITILE <<< %ld",(long)(i+1)];
        NSString *subTitle=[NSString stringWithFormat:@"WO SHI SUBTITLE >>> %ld",(long)(i+1)];
        NSString *imgURL=[NSString stringWithFormat:@"https://picsum.photos/200/200?random=%ld",(long)(i+1)];
        CellType currentType;
                if (i % 3 == 0) {
                    currentType = CellTypeTXT;
                } else if (i % 3 == 1) {
                    currentType = CellTypeIMG;
                } else {
                    currentType = CellTypeMIX;
                }
        LBWModel *model=[LBWModel ImageModelWithTitle:title SubTitle:subTitle ImageURL:imgURL CellType:currentType];
        [self.dataArray addObject:model];
    }
    [self.tableView reloadData];
    
}


#pragma mark-datasource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.dataArray.count;
}
-(UITableViewCell*)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    LBWModel *model=self.dataArray[indexPath.row];
    switch (model.type) {
        case CellTypeTXT:
        {
            LBWCellTXT *cell=[tableView dequeueReusableCellWithIdentifier:@"cellTXT" forIndexPath:indexPath];
            [cell CellWithTXTModel:model];
            return cell;
        }
  
        case CellTypeIMG:
        {
            LBWCellTIMG *cell=[tableView dequeueReusableCellWithIdentifier:@"cellIMG" forIndexPath:indexPath];
            [cell CellWithIMGModel:model];
            return cell;
        }

        case CellTypeMIX:
        {
            LBWCellMIX *cell=[tableView dequeueReusableCellWithIdentifier:@"cellMIX" forIndexPath:indexPath];
            [cell CellWithMIXModel:model];
            return cell;
        }

    }

    
}

- (void)tableView:(UITableView *)tableView prefetchRowsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths
{
    NSMutableArray *preurls=[NSMutableArray array];
    for (NSIndexPath *indexPath in indexPaths) {
        if (indexPath.row<self.dataArray.count) {
            LBWModel* model=self.dataArray[indexPath.row];
            if (model.type !=0 &&model.imgURL.length>0) {
                NSURL * urls=[NSURL URLWithString:model.imgURL];
                if (urls) {
                    [preurls addObject:urls];
                }
            }
            
        }
    }
    [[SDWebImagePrefetcher sharedImagePrefetcher]prefetchURLs:preurls];
}

#pragma mark-delegate
- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat height=cell.frame.size.height;
    if (!self.cachedHeight[indexPath]) {
        self.cachedHeight[indexPath]=@(height);
        NSLog(@"缓存了%ld行",(long)(indexPath.row+1));
            
    }
}

- (CGFloat)tableView:(UITableView *)tableView estimatedHeightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSNumber *CachedHeight=self.cachedHeight[indexPath];
    if (CachedHeight) {
        return CachedHeight.doubleValue;
    }
    return 100;
    
}

@end
