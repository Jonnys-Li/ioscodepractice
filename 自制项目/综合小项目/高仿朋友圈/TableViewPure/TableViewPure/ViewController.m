//
//  ViewController.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "ViewController.h"
#import "MomentModel.h"
#import "MomentCellFactory.h"
#import "MomentTextCell.h"
#import "MomentSingleImageCell.h"
#import "MomentMultipleImagesCell.h"
#import <SDWebImage/SDWebImage.h>

@interface ViewController () <UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray<MomentModel *> *dataArray;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *heightCache;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupViews];
    [self loadData];
    self.title = @"朋友圈";
    self.view.backgroundColor = [UIColor whiteColor];

}
-(void)setupViews{
    self.tableView =[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStyleGrouped];

    self.tableView.delegate=self;
    self.tableView.dataSource=self;
//    self.tableView.estimatedRowHeight=100;
//    self.tableView.rowHeight=UITableViewAutomaticDimension;
    [self.view addSubview:self.tableView];
    
    //注册cell
    [MomentCellFactory registerCellForTableView:self.tableView];
}

-(void)loadData
{
    self.dataArray=[NSMutableArray array];
    NSArray *names=@[@"张三",@"李四",@"王五",@"赵六",@"钱七",@"孙吧",@"周九",@"吴十"];
    NSArray *contents=@[
        
        @"今天天气真好",
        @"这是一条比较长的文字内容导航啊三大联赛等级啊设计大赛了肯德基阿里斯顿将阿里加大了基督教啊索朗多吉啊索朗多吉啊理解大家的理解啊来得及啊丽江大理加大了对撒娇的",
        @"分享一张美图",
        @"九宫格图片展示",
        @"生活很美好",
        @"记录每一天",
        @"分享快乐时光呀"
    ];
    for (NSInteger i=0; i<20; i++) {
        MomentModel *model =[[MomentModel alloc]init];
        model.momentId=[NSString stringWithFormat:@"%ld",(long)(i+1)];
        model.userName=names[i%names.count];
        model.avatarUrl=[NSString stringWithFormat:@"https://picsum.photos/40/40?random=%ld",(long)(i+1)];
        model.content=contents[i% contents.count];
        model.timeString=[NSString stringWithFormat:@"%ld小时前",(long)(i+1)];
        
        //根据索引决定图片类型
        NSInteger type =i % 3;
        if (type==0) {
            model.imageUrls=@[];
            
        }else if(type ==1)
        {
            model.imageUrls=@[[NSString stringWithFormat:@"https://picsum.photos/400/400?random=%ld",(long)(100+i)]];
            
        }else
        {
            NSInteger imageCount=(i % 9)+1;
            NSMutableArray *urls=[NSMutableArray array];
            for (NSInteger j=0; j<imageCount; j++) {
                [urls addObject:[NSString stringWithFormat:@"https://picsum.photos/300/300?random=%ld",(long)(200+i*10+j)]];
            }
            model.imageUrls=urls;
        }
        [self.dataArray addObject:model];
        
    }
    [self.tableView reloadData];
    [self preFetchImages];
    
    
    
}

#pragma mark - UITableViewDataSource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return  self.dataArray.count;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    MomentModel *model=self.dataArray[indexPath.row];
    NSString *identifier =[MomentCellFactory cellidentifierForModel:model];
    UITableViewCell *cell =[MomentCellFactory cellForIdentifier:identifier tableView:tableView indexPath:indexPath];
    
    if ([cell isKindOfClass:[MomentBaseCell class]]) {
        [(MomentBaseCell *)cell configureWithModel:model];
    }
    
    return cell;
}


#pragma mark - UITableViewDelegate
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    MomentModel *model=self.dataArray[indexPath.row];
    NSString *key=model.momentId;
    
    if (self.heightCache[key]) {
        return [self.heightCache[key] floatValue];
    }
    CGFloat width =CGRectGetWidth(tableView.frame);
    CGFloat height=0;
    MomentType type=[model determinType];
    switch (type) {
        case MomentTypeText:
            height=[MomentTextCell heightForModel:model width:width];
            break;
        case MomentTypeSingleImage:
            height=[MomentSingleImageCell heightForModel:model width:width];
            break;
        case MomentTypeMutipleImage:
            height=[MomentMultipleImagesCell heightForModel:model width:width];
            break;
    }
    //缓存高度
    self.heightCache[key]=@(height);
    return height;
}

#pragma mark - 图片预加载

-(void)preFetchImages{
    NSArray *visibleIndexPaths=[self.tableView indexPathsForVisibleRows];
    if (visibleIndexPaths.count ==0) {
        return;
    }
    NSInteger firstIndex=[[visibleIndexPaths firstObject]row];
    NSInteger lastIndex=[[visibleIndexPaths lastObject]row];
    
    NSMutableArray<NSURL *> *urls=[NSMutableArray array];
    NSInteger start=MAX(0,firstIndex-5);
    NSInteger end =MIN(self.dataArray.count-1, lastIndex+5);
    for (NSInteger i =start; i<=end; i++) {
        MomentModel *model=self.dataArray[i];
        if (model.avatarUrl.length >0) {
            [urls addObject:[NSURL URLWithString:model.avatarUrl]];
            
        }
        for (NSString *url in model.imageUrls) {
            if (url.length >0) {
                [urls addObject:[NSURL URLWithString:url]];
            }
        }
    }
    if (urls.count >0) {
        [[SDWebImagePrefetcher sharedImagePrefetcher]prefetchURLs:urls];
    }
}
@end
