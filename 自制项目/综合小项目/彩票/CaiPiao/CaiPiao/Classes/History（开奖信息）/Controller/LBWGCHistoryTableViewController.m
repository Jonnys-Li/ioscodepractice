//
//  LBWGCHistoryTableViewController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWGCHistoryTableViewController.h"
#import "LBWCollectionViewCell.h"
#import "LBWCollectionViewCustomLayOut.h"
@interface LBWGCHistoryTableViewController ()<UICollectionViewDelegate,LBWWaterfallLayoutDelegate,UICollectionViewDataSource>
@property (nonatomic,strong) UICollectionView *collectionView;

@property(nonatomic,strong)CADisplayLink *displayLink;
@property(nonatomic,assign)NSTimeInterval lastTimestamp;//上一次刷新的时间戳
@property(nonatomic,assign)NSInteger count;//记录两次刷新间的次数
@property(nonatomic ,strong) UILabel *fpsLabel;
@end

@implementation LBWGCHistoryTableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupViews];
    [self setupFPSLabel];
    [self setupFPSMonitor];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // 显示FPS Label
    if (self.fpsLabel) {
        self.fpsLabel.hidden = NO;
        // 确保在最上层
        UIWindow *mainWindow = nil;
        if (@available(iOS 13.0, *)) {
            for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
                if (scene.activationState == UISceneActivationStateForegroundActive) {
                    mainWindow = scene.windows.firstObject;
                    break;
                }
            }
        }
        if (!mainWindow) {
            mainWindow = [UIApplication sharedApplication].windows.firstObject;
        }
        if (mainWindow) {
            [mainWindow bringSubviewToFront:self.fpsLabel];
        }
    }
}

//- (void)viewWillDisappear:(BOOL)animated {
//    [super viewWillDisappear:animated];
//    // 隐藏FPS Label
//    if (self.fpsLabel) {
//        self.fpsLabel.hidden = YES;
//    }
//}

//- (void)dealloc {
//    // 清理资源
//    [self.displayLink invalidate];
//    self.displayLink = nil;
//    [self.fpsLabel removeFromSuperview];
//    self.fpsLabel = nil;
//}
-(void)setupViews{
    LBWCollectionViewCustomLayOut *layout=[[LBWCollectionViewCustomLayOut alloc]init];
    layout.columnCount=2;
    layout.delegate=self;
    
    
    //2.创建CollectionView
    self.collectionView = [[UICollectionView alloc] initWithFrame:self.view.bounds collectionViewLayout:layout];
    self.collectionView.backgroundColor=[UIColor whiteColor];
    
    //3.设置数据源与代理
    self.collectionView.dataSource=self;
    self.collectionView.delegate=self;
    //4.注册cell
    [self.collectionView registerClass:[LBWCollectionViewCell class] forCellWithReuseIdentifier:@"cellID"];
    [self.view addSubview:self.collectionView];
    
}


-(void)setupFPSLabel{
    // 方案：直接添加到主窗口，更简单可靠
    // 1. 获取主窗口
    UIWindow *mainWindow = nil;
    if (@available(iOS 13.0, *)) {
        for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive) {
                mainWindow = scene.windows.firstObject;
                break;
            }
        }
    }
    if (!mainWindow) {
        mainWindow = [UIApplication sharedApplication].windows.firstObject;
    }
    
    if (!mainWindow) {
        NSLog(@"无法获取主窗口，FPS显示将不可用");
        return;
    }
    
    // 2. 计算安全区域顶部位置（适配刘海屏）
    CGFloat statusBarHeight = 0;
    if (@available(iOS 13.0, *)) {
        for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive) {
                statusBarHeight = scene.statusBarManager.statusBarFrame.size.height;
                break;
            }
        }
    }
    if (statusBarHeight == 0) {
        statusBarHeight = [UIApplication sharedApplication].statusBarFrame.size.height;
    }
    if (statusBarHeight == 0) {
        statusBarHeight = 44; // 默认状态栏高度（刘海屏）
    }
    
    // 3. 创建FPS Label
    CGFloat labelWidth = 80;
    CGFloat labelHeight = 30;
    CGFloat labelX = 20;
    CGFloat labelY = statusBarHeight + 5; // 状态栏下方5像素
    
    self.fpsLabel = [[UILabel alloc] initWithFrame:CGRectMake(labelX, labelY, labelWidth, labelHeight)];
    self.fpsLabel.backgroundColor = [UIColor colorWithWhite:0 alpha:0.7];
    self.fpsLabel.textColor = [UIColor whiteColor];
    self.fpsLabel.textAlignment = NSTextAlignmentCenter;
    self.fpsLabel.font = [UIFont boldSystemFontOfSize:14];
    self.fpsLabel.layer.cornerRadius = 5;
    self.fpsLabel.clipsToBounds = YES;
    self.fpsLabel.text = @"FPS:___";
    self.fpsLabel.userInteractionEnabled = NO; // 不拦截触摸事件
    
    // 4. 将Label添加到主窗口，确保在最上层
    [mainWindow addSubview:self.fpsLabel];
    [mainWindow bringSubviewToFront:self.fpsLabel];
}



-(void)setupFPSMonitor{
    //1.创建一个CADisplayLink，绑定handelDisplayLink方法
    self.displayLink=[CADisplayLink displayLinkWithTarget:self selector:@selector(handleDisplayLink:)];
    //2.将其添加到当亲啊的RunLoop里面
    //使用CommandModes确保滚动列表时也可以运行
    [self.displayLink addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSRunLoopCommonModes];
}
- (void)handleDisplayLink:(CADisplayLink *)displayLink {
    if (self.lastTimestamp == 0) {
        self.lastTimestamp = displayLink.timestamp;
        return;
    }
    
    self.count++;
    NSTimeInterval delta = displayLink.timestamp - self.lastTimestamp;
    if (delta < 1) return; // 每秒更新一次
    
    double fps = self.count / delta;
    self.lastTimestamp = displayLink.timestamp;
    self.count = 0;
    
    // 更新浮窗文字
    int fpsInt = (int)round(fps);
    self.fpsLabel.text = [NSString stringWithFormat:@"FPS: %d", fpsInt];
    
    // 根据性能改变颜色：大于55帧绿色，低于50帧红色
    if (fpsInt >= 55) {
        self.fpsLabel.textColor = [UIColor greenColor];
    } else if (fpsInt >= 50) {
        self.fpsLabel.textColor = [UIColor yellowColor];
    } else {
        self.fpsLabel.textColor = [UIColor redColor];
    }
}
#pragma mark - collection view data source
-(NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return 100;
}


-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath
{
    LBWCollectionViewCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"cellID" forIndexPath:indexPath];
    cell.backgroundColor=[UIColor orangeColor];
    return cell;
}
#pragma mark -LBWCustomLayoutDelegate
-(CGFloat)waterfallLayout:(id)layout heightForItemIndex:(NSInteger)index itemWidth:(CGFloat)itemWidth
{
    return 100+arc4random_uniform(150);
}

@end
