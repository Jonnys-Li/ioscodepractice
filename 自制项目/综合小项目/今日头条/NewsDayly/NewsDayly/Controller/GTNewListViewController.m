//
//  ViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "GTNewListViewController.h"
#import "GTNetworkManager.h"
#import "GTNewsitem.h"
#import "GTNewsTableViewCell.h"
#import "GTNewsStandardCell.h"
#import "GTNewsLargeImageCell.h"
#import "GTNewsHotPointCell.h"
#import "TableViewNewsDetailViewController.h"


#import <YYModel/YYModel.h>
#import <Masonry/Masonry.h>
#import <MJRefresh/MJRefresh.h>

@interface GTNewListViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)NSMutableArray<GTNewsItem*> *dataArray;
@property(nonatomic,strong)UITableView *tableView;
@end

@implementation GTNewListViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"今日头条";
    self.dataArray=[NSMutableArray array];
    [self loadData];
    [self setupRefresh];
}
-(void)loadData{
    __weak typeof (self) weakSelf=self;
    
    // 使用 mock 数据测试
    [[GTNetworkManager sharedManager]fetchMockNewsSuccess:^(NSDictionary *_Nullable responseObject)
     {
        if (responseObject) {
            //1.提取JSON中的数组部分
            NSArray *itemDictionaries=responseObject[@"data"];
            if (itemDictionaries && [itemDictionaries isKindOfClass:[NSArray class]]) {
                //2.使用YYModel将字典转化为数据模型
                NSArray *items=[NSArray yy_modelArrayWithClass:[GTNewsItem class] json:itemDictionaries];
                //如果刷新就清空数据
                if (weakSelf.dataArray.count>15 &&  weakSelf.tableView.mj_header.isRefreshing) {
                    [weakSelf.dataArray removeAllObjects];
                }
                //3.为每个 item 设置对应的 cellType
                for (GTNewsItem *item in items) {
                    item.cellTp = weakSelf.cellType;
                }
                //4.更新数据源
                [weakSelf.dataArray addObjectsFromArray:items];
                //5.刷新表格视图!!!(不刷新就看不到数据）
                dispatch_async(dispatch_get_main_queue(), ^{
                    __strong typeof(weakSelf) strongSelf=weakSelf;
                    if (strongSelf.tableView) {
                        [strongSelf.tableView reloadData];
                        // 如果正在刷新，结束刷新状态
                        if (strongSelf.tableView.mj_header && weakSelf.tableView.mj_header.isRefreshing) {
                            [strongSelf.tableView.mj_header endRefreshing];
                        }
                    }
                });
                //6.打印测试，看看第一个新闻的标题
                if (weakSelf.dataArray.count >0) {
                    NSLog(@"✅ Mock 数据加载成功！频道：%@", weakSelf.channelName);
                    NSLog(@"第一条新闻标题： %@",weakSelf.dataArray.firstObject.title);
                    NSLog(@"作者： %@",weakSelf.dataArray.firstObject.authorName);
                    NSLog(@"共加载 %lu 条新闻", (unsigned long)weakSelf.dataArray.count);
                } else {
                    NSLog(@"⚠️ 数据数组为空");
                }
            } else {
                NSLog(@"⚠️ JSON 中没有找到 data 数组");
            }
        } else {
            NSLog(@"⚠️ 返回数据为空");
        }
    }];
}
//SetUpUI
-(void)setupSubviews{
    //这个方法在BaseViewController的viewDidiLoad里会被调用
    self.tableView=[[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    
    // 根据 cellType 注册不同的 cell 类
    [self registerCellsForCellType:self.cellType];
    
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.edges.equalTo(self.view);//铺满全屏
    }];
    
}

// 根据 cellType 注册对应的 cell 类
-(void)registerCellsForCellType:(GTNewsItemCellType)cellType {
    switch (cellType) {
        case GTNewsItemCellTypePreference: // 推荐 - 标准布局
        case GTNewsItemCellTypeSociety: // 社会 - 标准布局
            [self.tableView registerClass:[GTNewsStandardCell class] forCellReuseIdentifier:@"StandardCell"];
            break;
        case GTNewsItemCellTypeSameCity: // 同城 - 大图布局
        case GTNewsItemCellTypeAmusement: // 娱乐 - 大图布局
            [self.tableView registerClass:[GTNewsLargeImageCell class] forCellReuseIdentifier:@"LargeImageCell"];
            break;
        case GTNewsItemCellTypeHotPoint: // 热点 - 大图布局
            [self.tableView registerClass:[GTNewsHotPointCell class] forCellReuseIdentifier:@"HotPointCell"];
            break;
    }
}

// 根据 cellType 获取对应的 cell identifier
-(NSString *)cellIdentifierForCellType:(GTNewsItemCellType)cellType {
    switch (cellType) {
        case GTNewsItemCellTypePreference:
        case GTNewsItemCellTypeSociety:
            return @"StandardCell";
        case GTNewsItemCellTypeSameCity:
        case GTNewsItemCellTypeAmusement:
            return @"LargeImageCell";
        case GTNewsItemCellTypeHotPoint:
            return @"HotPointCell";
    }
}

-(void)setupRefresh{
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
    self.tableView.mj_header = header;
    

}

-(void)fetchData{
    if ([self.channelName isEqualToString:@"热点"]) {
        //请求热点接口，返回CellTp
        
    }
    
}


#pragma mark-TbaleView DataSource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.dataArray.count;
    
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row < self.dataArray.count) {
        GTNewsItem *item = self.dataArray[indexPath.row];
        NSString *identifier = [self cellIdentifierForCellType:item.cellTp];
        GTNewsTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier forIndexPath:indexPath];
        [cell layoutWithModel:item];
        return cell;
    }
    // 默认返回标准 cell（不应该到达这里）
    GTNewsTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"StandardCell" forIndexPath:indexPath];
    return cell;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.row < self.dataArray.count) {
        GTNewsItem *item = self.dataArray[indexPath.row];
        // 根据不同的 cellType 返回不同的高度
        switch (item.cellTp) {
            case GTNewsItemCellTypeSameCity: // 同城 - 大图布局
            case GTNewsItemCellTypeAmusement: // 娱乐 - 大图布局
                return 220; // 大图布局需要更高的高度
            case GTNewsItemCellTypeHotPoint: // 热点 - 大图片
                return 120;
            case GTNewsItemCellTypePreference: // 推荐
            case GTNewsItemCellTypeSociety: // 社会
            default:
                return 100; // 标准布局
        }
    }
    return 100;
}

#pragma mark- push delegate
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (indexPath.row < self.dataArray.count) {
        GTNewsItem *item = self.dataArray[indexPath.row];
        
        // 使用 TableViewNewsDetailViewController 来显示详情
        TableViewNewsDetailViewController *detailVC = [[TableViewNewsDetailViewController alloc] initWithItem:item];
        
        // 执行跳转
        [self.navigationController pushViewController:detailVC animated:YES];
    }
}


@end
