//
//  TableViewDemoViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//
/*
 1.UITableView基础
 - 数据源方法（DAtASource）
    - `numberofSctionsInTableView:` - 返回分组的数量
    - `tableView:numberOfRowsInsection:` - 返回每个分组的行数
    - `tableView:cellForRowAtIndexPath:` - 返回cell的实例
 - 代理方法：
    - `tableView:heightForRowIndexPath`:-返回Cell高度
    - `tableView:didSelectRowAtIndexPath` - cell点击事件
    - `tableView:willDisplayCell:forRowAtIndexPath`: - cell即将显示
 
 2.Cell 的重用机制：
- 核心方法：
    //注册cell类
    [tableView registerFromClass:[UItbaleViewCell class] forCellReuseIdentifier:@"cellID"];
    //从重用池中获取cell
    UITableViewCell *cell=[tableViewCell dequeReuesableCellWithIdetifier:@"cellID" indexpath:indexPath];
 - 重用 的原理
    - UItableView维护一个Cell到重用池
    - 当cell滚出屏幕时，会被放入重用池中
    - 需要新的cell时，优先从重用池中获取
    - 如果重用池为空，才创建新的cell
 3.cell的高度计算
- 固定高度
 ```objc
 -(CGFloat) tableView:(UITableView *) tableView heightForRowAtIndexPath:(NSIndexPath *)indexPaht{
 return 80.0;
 }
 ```
 - 动态高度
    - 使用Autolayout计算
    - 设置`estimatedRowHeight` 和`rowHeight`=UITableViewAutomaticDimension`
    - 或者手动计算高度并缓存
 4.高度缓存策略
 //使用字典缓存
 ```objc
 @property(nonatomic,strong) NSMutableDictionary *heightCache;
 -(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
 NSStirng *key=[NSString stringWithFormat:@"%ld - %ld",indexPath.section,indexPath.row];
 NSNumber *cacheedHeight=self.heightCache[key];
 if(cachedHeight)
 {
 return [cacheedHeight floatValue];
 }
 //计算高度
 CGFloat height=[self.calculateHeightForIndexPath:indexPath];
 self.heightCache[key]=@(height);
 return height;
 ```
 5.性能优化
 - 减少视图层级
 - 避免在`cellForRowAtIndexPath:`中做复杂计算
 - 使用高度缓存避免重复计算
 - 图片异步加载和缓存
 - 使用`estimatedheight`优化初始渲染
 
 */

#import "TableViewDemoViewController.h"
#import "DataModel.h"
#import "CustomTableViewCell.h"
#import "HeightCache.h"
@interface TableViewDemoViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong) UITableView *tableView;
@property (nonatomic ,copy)NSArray <DataModel *> *dataArray;
@property (nonatomic ,strong)HeightCache *heightCache;
@end

@implementation TableViewDemoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"UItableView";
    self.view.backgroundColor=[UIColor whiteColor];
    self.heightCache=[[HeightCache alloc]init];
    [self setupTableView];
    [self loadData];
    

}

-(void)setupTableView{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.dataSource=self;
    self.tableView.delegate=self;
    
    //register
    [self.tableView registerClass:[CustomTableViewCell class] forCellReuseIdentifier:@"cellID"];
    
    //自动注册高度
    self.tableView.estimatedRowHeight=100;
    self.tableView.rowHeight=UITableViewAutomaticDimension;
    [self.view addSubview:self.tableView];
}
-(void)loadData{
    NSMutableArray *array=[NSMutableArray array];
    for (NSInteger i=0; i<50; i++) {
        NSString *title=[NSString stringWithFormat:@"Title %ld",(long)i];
        NSString *content=[NSString stringWithFormat:@"ZHe SHI DI %ld Tiao Nei RONG",(long)i];
        //随机生成不同长度的内容，用于演示动态高度
        for (NSInteger j=0; j<arc4random() %5; j++) {
            content=[content stringByAppendingString:@"这是一条额外的内容"];
            
        }
        DataModel *model=[DataModel modelWithTitle:title content:content];
        [array addObject:model];
    }
    self.dataArray=array;
    [self.tableView reloadData];
}

#pragma mark-dataSource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    CustomTableViewCell *cell=[self.tableView dequeueReusableCellWithIdentifier:@"cellID" forIndexPath:indexPath];
    DataModel *model=self.dataArray[indexPath.row];
    [cell configureWithModel:model];
    return cell;
}
#pragma  mark- delegate
-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
 //cell即将显示，可以在这里预加载数据
}
-(void)tableView:(UITableView *)tableView didEndDisplayingCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    //cell已经不可见，可以取消加载任务
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    //如果使用自动高度，这个方法可以不实现
    //这里演示高度缓存的使用
    //先从缓存中获取
    CGFloat cachedHeight=[self.heightCache heightForIndexPath:indexPath];
    if (cachedHeight >0) {
        return cachedHeight;
    }
    //计算高度
    DataModel *model=self.dataArray[indexPath.row];
    CGFloat height=60 +model.content.length *0.5 ;//简化计算方法
    //缓存高度
    [self.heightCache chacheHeight:height forIndexPath:indexPath];
    return height;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath

{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSLog(@"%ld 行",(long)indexPath.row);
}

@end
