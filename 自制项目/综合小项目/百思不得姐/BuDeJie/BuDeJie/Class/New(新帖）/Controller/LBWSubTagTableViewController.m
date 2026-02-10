//
//  LBWSubTagTableViewController.m
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import "LBWSubTagTableViewController.h"
#import "LBWSubTagModel.h"
#import "LBWSubTagTableViewCell.h"
#import <AFNetworking/AFNetworking.h>
#import <MJExtension/MJExtension.h>
@interface LBWSubTagTableViewController ()<UITableViewDelegate ,UITableViewDataSource>
@property(nonatomic,strong)UITableView *tableView;
@property (nonatomic,copy)NSArray * dataArray;
@end

@implementation LBWSubTagTableViewController
//接口文档：请求url，（基本的请求url+请求参数） 请求方式
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor redColor];
    [self LoadData];
    [self setupUI];

}
-(void)LoadData
{
    //1.创建请求会话管理
    AFHTTPSessionManager *mgr=[AFHTTPSessionManager manager];
    //2.拼接参数
    // 知乎日报的最新新闻接口
    NSString *url = @"https://news-at.zhihu.com/api/4/news/latest";

    [mgr GET:url
     parameters:nil
      headers:nil
     progress:nil
      success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        // 1. 知乎日报 API 返回格式：{"date": "...", "stories": [...], "top_stories": [...]}
        // 我们需要的是 stories 数组
        NSArray *dictArray = responseObject[@"stories"];
        
        if (!dictArray || ![dictArray isKindOfClass:[NSArray class]]) {
            NSLog(@"错误：无法获取 stories 数组");
            return;
        }
        
        NSLog(@"获取到 %lu 条数据", (unsigned long)dictArray.count);
        
        // 2. 字典数组 -> 模型数组
        NSArray *storyModels = [LBWSubTagModel mj_objectArrayWithKeyValuesArray:dictArray];
        
        NSLog(@"转换后模型数量: %lu", (unsigned long)storyModels.count);
        
        // 3. 赋值并刷新界面
        self.dataArray = storyModels;
        
        // 4. 在主线程刷新界面
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.tableView reloadData];
        });
        
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        NSLog(@"请求失败: %@", error.localizedDescription);
    }];
}
-(void)setupUI
{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStyleGrouped];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    [self.view addSubview:self.tableView];
    [self.tableView registerClass:[LBWSubTagTableViewCell class] forCellReuseIdentifier:@"cellID"];
    
}

#pragma mark - Table view data source

//- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
//
//    return 0;
//}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {

    return self.dataArray.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    LBWSubTagTableViewCell* cell=[tableView dequeueReusableCellWithIdentifier:@"cellID" forIndexPath:indexPath];
    LBWSubTagModel *model=self.dataArray[indexPath.row];
    [cell CellWithModel:model];
    return cell;
}
@end
