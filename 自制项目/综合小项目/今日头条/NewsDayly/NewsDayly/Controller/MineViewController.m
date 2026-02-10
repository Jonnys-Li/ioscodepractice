//
//  MineViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/15.
//

#import "MineViewController.h"
#import "GTMineTableViewCell.h"
#import "GTMineItem.h"
#import "GTNetWorkManager.h"


#import <YYModel/YYModel.h>
#import <Masonry/Masonry.h>
#import <MJRefresh/MJRefresh.h>

@interface MineViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)NSMutableArray<GTMineItem*> *dataArray;
@property(nonatomic,strong)UITableView *tableView;
@end

@implementation MineViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.dataArray=[NSMutableArray array];
    [self.tableView.mj_header beginRefreshing];
}

-(void)loadData{
    //从本地获取JSON文件
    NSString *path=[[NSBundle mainBundle]pathForResource:@"my" ofType:@"json"];
    NSData *data=[NSData dataWithContentsOfFile:path];
    if (data) {
        //用YYModel将JSON转化为对象数组
        NSArray *dictArray=[NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableContainers error:nil];
        NSArray<GTMineItem*> *items=[NSArray yy_modelArrayWithClass:[GTMineItem class] json:dictArray];
        
        //update
        [self.dataArray removeAllObjects];
        [self.dataArray addObjectsFromArray:items];
    }
    //刷新UI
       dispatch_async(dispatch_get_main_queue(), ^{
           [self.tableView reloadData];
           if (self.tableView.mj_header.isRefreshing) {
               [self.tableView.mj_header endRefreshing];
           }
       });
    
}

-(void)setupSubviews{
    self.tableView=[[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    self.tableView.backgroundColor=[UIColor whiteColor];
  
    
    
    //注册cell
    [self.tableView registerClass:[GTMineTableViewCell class] forCellReuseIdentifier:@"MineCell"];
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.edges.equalTo(self.view);
        
    }];
    [self setupRefresh];
}
-(void)setupRefresh
{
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

#pragma mark-UITableView DataSource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    GTMineTableViewCell *cell=[tableView dequeueReusableCellWithIdentifier:@"MineCell"forIndexPath:indexPath];
    if (indexPath.row<self.dataArray.count) {
        GTMineItem *item=self.dataArray[indexPath.row];
        [cell layoutWithModel:item];
    }
    
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.dataArray.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 120;  // 增加高度以更好地显示所有内容
}

@end
