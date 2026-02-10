//
//  ViewController.m
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import "ViewController.h"
#import "LBWModel.h"
#import "LBWUITableViewCell.h"
#import "LBWFPSLabel.h"
#import "LBWCellFactory.h"
@interface ViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSArray *dataArray;
@property(nonatomic,strong)LBWFPSLabel *FPSLabel;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"UITableView的所有知识点";
    self.view.backgroundColor=[UIColor whiteColor];
    [self setupTableView];
    [self loadData];
    [self setupFpsLabel];
    

}

-(void)setupTableView
{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    //使用工厂模式注册所有cell类型
    [LBWCellFactory registerCellsForTableView:self.tableView];
    
    //动态注册cell的高度
    self.tableView.estimatedRowHeight=100;
    self.tableView.rowHeight=UITableViewAutomaticDimension;
    
    [self.view addSubview:self.tableView];

    
}

-(void)loadData
{
    NSMutableArray *array=[NSMutableArray array];
    for (int i=0; i<50; i++) {
        NSString *title=[NSString stringWithFormat:@"标题是 %ld",(long)i];
        // 生成随机长度的内容
            NSMutableString *randomText = [NSMutableString stringWithString:@"内容："];
            // 随机重复 1 到 10 次
            uint32_t repeatCount = arc4random_uniform(10) + 1;
            for (int j = 0; j < repeatCount; j++) {
                [randomText appendString:@"这是随机增加的长文本测试数据，用来撑开 Cell。"];
            }
        //随机生成图片
        NSString *randomImgURL=[NSString stringWithFormat:@"https://picsum.photos/200/200?random=%ld",(long)i];
        //有了数据，有了接受方法，但是没有模型-->创建一个模型
        //cell的种类随机
        CellType tp;
        switch (i%3) {
            case 0:
                tp=CellTypeText;
                break;
            case 1:
                tp=CellTypeImage;
                break;
            case 2:
                tp=CellTypeLong;
                break;
            default:
                tp=CellTypeText;
                break;
        }
        LBWModel *model=[LBWModel modelWithTitle:title content:randomText imgURL:randomImgURL celltype:tp];//tp定义在哪里？-》转到工厂化cell创建
        [array addObject:model];
    }
    self.dataArray=array;
    [self.tableView reloadData];
    
}


-(void)setupFpsLabel
{
    self.FPSLabel=[LBWFPSLabel showFPSLabelInView:self.view];
    
}
#pragma mark-DataSource

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.dataArray.count;
}

-(UITableViewCell*)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{

    LBWModel *model=self.dataArray[indexPath.row];
    return [LBWCellFactory cellForTableView:tableView atIndexPath:indexPath withModel:model];
}

#pragma mark-delegate
// 使用自动高度，但提供不同的估算高度以优化性能
-(CGFloat)tableView:(UITableView *)tableView estimatedHeightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    LBWModel *model=self.dataArray[indexPath.row];
    // 使用工厂模式获取基础估算高度
    return [LBWCellFactory estimatedHeightForModel:model];
}
@end
