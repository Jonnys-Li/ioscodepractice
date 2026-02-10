//
//  ImagePreloadViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//
/*
 1.图片预加载
 - 预加载策略
    - 提前加载：在Cell即将显示的前，提前加载图片
    - 预加载范围：通常预加载当前可见区域前后各一屏的内容
    - 优先级管理：可见区域的图片优先级最高
 - 实现方式
```objc
 //在willDisplayCell中预加载
 -(void)tableView:(UITabeView *)tableView willDisplayCell:(UItableViewCell*)cell forRowAtIndexPath:(NSIndexPath *)indexPath{
 //预记载当前cell和后续cell的图片
 NSInteger startIndex=indexPath.row;
 NSInteger endIndex =MIN(startIndex +5,self.dataArray.count -1);
 for(NSInteger i =startIndex; i<=endIndex; i++)
 {
 [self preloadImageAtIndex: i];
 }
 }
 ```
 2.异步解码
 - 为什么需要异步解码？
    - 图片解码是CPU密集型操作
    - 在主线程解码会导致UI卡顿
    - 解码后的图片占用内存比较大
 - 实现方式：
 ```objc
 -(void)loadImageAsync:(NSString*)imageURL completion:(void(^)(UIImage *image))completion{
 dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT,0),^{
 //在后台线程解码
 UIImage *image=[UIIMage imageWithContentFile:imagePath];
 UIIMage *decodedImage=[self decodedImahgedWithImage:image];
 dispatch_async(dispath_get_main_queue(),^{
 completion(decodedImage);
        });
    });
 }
 ```
 3.图片的缓存
 - 缓存策略
    - 内存缓存：使用NSCache，自动管理内存
    - 磁盘缓存：持久化存储，减少网络请求
    - 缓存清理：根据LRU策略自动清理
 - SDWebImage的使用
 ```objc
 #import <SDWebImage/SDWebImage.h>
 [cell.imageView sd_setImageWithURL:[NSURL URLWithString:imageURL]
 placeholderImage:[UIIMage imageNamed:@"placeholder"]
 options:SDWebImageRetryFailed;
 ```
 
 
 */


/*
#import "ImagePreloadViewController.h"
#import "CustomTableViewCell.h"
#import <SDWebImage/SDWebImage.h>
@interface ImagePreloadViewController ()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSArray<NSString *> *imageURLs;
@property(nonatomic,strong)NSMutableDictionary<NSString *, UIImage*>*imageCache;

@end

@implementation ImagePreloadViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"图片预加载实例";
    self.view.backgroundColor=[UIColor whiteColor];
    
    self.imageCache=[NSMutableDictionary dictionary];
    [self setupTableView];
    [self loadData];
    
}

-(void)setupTableView{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    [self.tableView registerClass:[CustomTableViewCell class] forCellReuseIdentifier:@"ImageCell"];
    [self.view addSubview:self.tableView];
    
}
-(void)loadData{
    //使用占位符URL
    NSMutableArray *urls=[NSMutableArray array];
    for (NSInteger i=0; i<50; i++) {
        NSString *url=[NSString stringWithFormat:@"https://picsum.photos/200/220?random=%ld",(long)i];
        [urls addObject:url];
    }
    self.imageURLs=urls;
    [self.tableView reloadData];
}

#pragma mark- dateSource
-(NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return self.imageURLs.count;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    CustomTableViewCell *cell=[self.tableView dequeueReusableCellWithIdentifier:@"ImageCell" forIndexPath:indexPath];
    NSString *imgURL=self.imageURLs[indexPath.row];
    //显示站位图
    cell.imageView.image=[UIImage imageNamed:@"placeholder"]?:[UIImage systemImageNamed:@"house.fill"];
    
    //检查缓存
    UIImage *cachedImage=self.imageCache[imgURL];
    if (cachedImage) {
        cell.imageView.image=cachedImage;
    }else{
        //异步加载图片
        [self loadImageASync:imgURL forcell:cell];
    }
    return cell;
}
#pragma mark-缓存图片
-(void)loadImageASync:(NSString*)imageURL forcell:(UITableViewCell*)cell{
    //在后台加载线程
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        //模拟网络延迟
        [NSThread sleepForTimeInterval:0.1];
        //简化处理，实际应该使用NSURLSession下载图片
        UIImage *img=[self createPlaceHolderImage];
        //在主线程中更新UI
        dispatch_async(dispatch_get_main_queue(),^{
            //检查Cell是否还在显示这个图片（避免Cell重用导致图片出错）
            if ([cell isKindOfClass:[CustomTableViewCell class]]) {
                cell.imageView.image=img;
                
            }
            //缓存图片
            self.imageCache[imageURL]=img;
        });
    });
}

-(UIImage*)createPlaceHolderImage{
    //创建一个简单的站位图片
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(200, 200), NO, 0);
    [[UIColor lightGrayColor]setFill];
    UIRectFill(CGRectMake(0, 0, 200, 200));
    UIImage *image=UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}

#pragma mark- UITableViewDeleGate
-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    //预加载当前和后续的几个cell图片
    NSInteger startIndex=indexPath.row;
    NSInteger endIndex=MIN(startIndex +3,self.imageURLs.count-1);
    for (NSInteger i=startIndex; i<=endIndex; i++) {
        [self preloadImageAtIndex:i];
    }
}
-(void)preloadImageAtIndex:(NSInteger)index{
    if (index<0||index>=self.imageURLs.count) {
        return;
    }
    NSString *imageURL=self.imageURLs[index];
    if (self.imageCache[imageURL]) {
        return;
    }
    
    //使用低优先级预加载
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0),^{
        UIImage *image=[self createPlaceHolderImage];
        dispatch_async(dispatch_get_main_queue(), ^{
            self.imageCache[imageURL]=image;
        });
    });
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(nonnull NSIndexPath *)indexPath
{
    return 100;
}
@end
 这种方式太慢太老了,使用SDWebImage才是正道
 
 */

#import "ImagePreloadViewController.h"
#import "CustomTableViewCell.h"
#import <SDWebImage/SDWebImage.h>
 
@interface ImagePreloadViewController()<UITableViewDelegate,UITableViewDataSource>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,copy) NSArray<NSString *> *imageURLs;


@end

@implementation ImagePreloadViewController

-(void)viewDidLoad
{
    [super viewDidLoad];
    self.title=@"SDWebImage";
    self.view.backgroundColor=[UIColor whiteColor];
    
    //不需要手动维护image字典，SDWebimage内部会自动处理内存和磁盘缓存
    [self setupTableView];
    [self loadData];
}

-(void)setupTableView{
    self.tableView=[[UITableView alloc]initWithFrame:self.view.bounds style:UITableViewStylePlain];
    [self.tableView registerClass:[CustomTableViewCell class] forCellReuseIdentifier:@"ImageID"];
    self.tableView.delegate=self;
    self.tableView.dataSource=self;
    [self.view addSubview:self.tableView];
    
}
-(void)loadData
{
    NSMutableArray *urls=[NSMutableArray array];
    for (NSInteger i=0; i<50; i++) {
        NSString *url=[NSString stringWithFormat:@"https://picsum.photos/200/220?random=%ld",(long)i];
        [urls addObject:url];
    }
    self.imageURLs=urls;
    [self.tableView reloadData];
    
}


#pragma mark-DAtaSource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.imageURLs.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    CustomTableViewCell *cell=[self.tableView dequeueReusableCellWithIdentifier:@"ImageID" forIndexPath:indexPath];
    NSString *imgURL=self.imageURLs[indexPath.row];
    /*
     使用SDWImage
     - 自动异步下载
     - 自动缓存（内存+磁盘）
     - 自动处理cell复用
     - 渐变动画：使用SDWebImageTransitionFade增加用户体验
     */
    [cell.imageView sd_setImageWithURL:[NSURL URLWithString:imgURL]
    placeholderImage:[UIImage systemImageNamed:@"photo"]
     options:SDWebImageRetryFailed
    ];
    return cell;
}

#pragma mark-delegate
/*
 预加载逻辑
 当用户滚动到某一行，提前下载接下来的5张图片放入缓存
 */
-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath{
    NSInteger nextIndex=indexPath.row +1;
    NSInteger prefectchCount=5;//预先加载的数量
    if (nextIndex <self.imageURLs.count) {
        NSInteger endIndex=MIN(nextIndex +prefectchCount,self.imageURLs.count -1);
        NSMutableArray *urlsToPrefetch=[NSMutableArray array];
        
        for (NSInteger i=nextIndex; i<= endIndex; i++) {
            [urlsToPrefetch addObject:[NSURL URLWithString:self.imageURLs[i]]];
            
        }
        //使用SDWebimage专用的预加载器，他在后台执行，不影响UI的流畅度
        [[SDWebImagePrefetcher sharedImagePrefetcher]prefetchURLs:urlsToPrefetch];
    }
}

@end
