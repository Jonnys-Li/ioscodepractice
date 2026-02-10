//
//  HomeViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "HomeViewController.h"
#import "GTNewListViewController.h"
#import "GTNewsItem.h"
#import <Masonry/Masonry.h>
#import <MJRefresh/MJRefresh.h>


@interface HomeViewController ()<UIScrollViewDelegate>
@property(nonatomic,strong)UIView *menuView;
@property(nonatomic,strong)UIScrollView *contentScrollView;
@property(nonatomic,strong)NSArray *channels;
@property(nonatomic ,assign)CGRect lastImageRect;

@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.channels=@[@"推荐",@"同城",@"热点",@"社会",@"娱乐"];
    [self setupUI];
    [self setupChildControllers];
    // 设置第一个按钮为选中状态
    [self selectButtonAtIndex:0];
}
-(void)setupUI
{
    //先放背景图
    [self setupHeaderBackground];
    //再放菜单栏
    [self setupMenuView];
    //最后放ScrollView
    [self setupContentView];
}
-(void)setupHeaderBackground
{
    UIImageView *bgImageView=[[UIImageView alloc]init];
    bgImageView.image=[UIImage imageNamed:@"news_banner"];
    bgImageView.contentMode=UIViewContentModeScaleAspectFill;
    bgImageView.clipsToBounds=YES;
    // 1. 开启用户交互
        bgImageView.userInteractionEnabled = YES;
        
        // 2. 添加点击手势
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapHeaderImage:)];
        [bgImageView addGestureRecognizer:tap];
    [self.view addSubview:bgImageView];
    [bgImageView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideTop);//bg延伸到安全区顶部
        
    }];
    
}
//专门处理菜单栏
-(void)setupMenuView
{
    self.menuView=[[UIView alloc]init];
    self.menuView.backgroundColor=[UIColor whiteColor];
    [self.view addSubview:self.menuView];
    
    [self.menuView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.left.right.equalTo(self.view);
        make.height.mas_equalTo(44);
        
    }];
    
    //分割线
    UIView *line=[[UIView alloc]init];
    line.backgroundColor=[UIColor colorWithWhite:0.9 alpha:1.0];
    [self.menuView addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.right.bottom.equalTo(self.menuView);
        make.height.mas_equalTo(0.5);
        
    }];
    [self setupMenuButtons];
}
-(void)setupContentView
{
    self.contentScrollView=[[UIScrollView alloc]init];
    self.contentScrollView.pagingEnabled=YES;
    self.contentScrollView.delegate=self;
    [self.view addSubview:self.contentScrollView];
    
    [self.contentScrollView mas_makeConstraints:^(MASConstraintMaker*make)
     {
        make.top.equalTo(self.menuView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];
    
}
-(void)setupMenuButtons{
    CGFloat btnWidth=self.view.bounds.size.width/self.channels.count;
    for (int i=0; i<self.channels.count; i++) {
        UIButton *btn=[UIButton buttonWithType:UIButtonTypeCustom];
        [btn setTitle:self.channels[i]  forState:UIControlStateNormal];
        [btn setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
        [btn setTitleColor:[UIColor redColor] forState:UIControlStateSelected];
        btn.titleLabel.font=[UIFont systemFontOfSize:14];
        btn.tag=i;
        [btn addTarget:self action:@selector(channelBtnClick:) forControlEvents:UIControlEventTouchUpInside];
        [self.menuView addSubview:btn];
        [btn mas_makeConstraints:^(MASConstraintMaker *make)
         {
            // 关键修复：根据索引 i 设置每个按钮的 left 位置
            make.left.equalTo(self.menuView).offset(i * btnWidth);
            make.top.bottom.equalTo(self.menuView);
            make.width.mas_equalTo(btnWidth);
        }];
    }
}
-(void)setupChildControllers{
    CGFloat screenWidth=self.view.bounds.size.width;
    
    for (int i=0; i<self.channels.count; i++) {
        //创建子列表控制器
        GTNewListViewController *vc=[[GTNewListViewController alloc]init];
        vc.channelName=self.channels[i];//传递频道表示，让子页面加载不同数据
        // 根据频道名称设置对应的 cellType
        vc.cellType = [self cellTypeForChannel:self.channels[i]];
        //建立父子关系
        [self addChildViewController:vc];
        
        //将自控制器的view添加到ScrollView中
        [self.contentScrollView addSubview:vc.view];
        //布局子View
        [vc.view mas_makeConstraints:^(MASConstraintMaker *make )
         {
            make.left.equalTo(self.contentScrollView).offset(i *screenWidth);
            make.top.width.height.equalTo(self.contentScrollView);
        }];
        [vc didMoveToParentViewController:self];
    }
    //设置滚动范围
    self.contentScrollView.contentSize=CGSizeMake(self.channels.count*screenWidth,0);
}


//响应点击跳转
-(void)channelBtnClick:(UIButton *)sender{
    CGFloat screenWidth=self.view.bounds.size.width;
    // 更新按钮选中状态
    [self selectButtonAtIndex:sender.tag];
    // 滚动到对应页面
    [self.contentScrollView setContentOffset:CGPointMake(sender.tag * screenWidth, 0) animated:YES];
}

// 选中指定索引的按钮
-(void)selectButtonAtIndex:(NSInteger)index {
    for (UIView *subview in self.menuView.subviews) {
        if ([subview isKindOfClass:[UIButton class]]) {
            UIButton *btn = (UIButton *)subview;
            btn.selected = (btn.tag == index);
        }
    }
}

// 根据频道名称返回对应的 cellType
-(GTNewsItemCellType)cellTypeForChannel:(NSString *)channelName {
    if ([channelName isEqualToString:@"推荐"]) {
        return GTNewsItemCellTypePreference;
    } else if ([channelName isEqualToString:@"同城"]) {
        return GTNewsItemCellTypeSameCity;
    } else if ([channelName isEqualToString:@"热点"]) {
        return GTNewsItemCellTypeHotPoint;
    } else if ([channelName isEqualToString:@"社会"]) {
        return GTNewsItemCellTypeSociety;
    } else if ([channelName isEqualToString:@"娱乐"]) {
        return GTNewsItemCellTypeAmusement;
    }
    return GTNewsItemCellTypePreference; // 默认返回推荐类型
}


#pragma mark - 图片放大缩小逻辑

-(void)tapHeaderImage:(UIGestureRecognizer *)tap
{
    UIImageView *imageView = (UIImageView *)tap.view;
    if (!imageView.image) return;

    // 1. 获取当前视图所在的窗口 (Window)
    UIWindow *window = self.view.window;
    if (!window) return;

    // 2. 转换坐标并保存到属性 self.lastImageRect 中
    // 将图片在它父视图里的位置，转换成在整个屏幕（window）里的绝对位置
    self.lastImageRect = [imageView convertRect:imageView.bounds toView:window];

    // 3. 创建背景遮罩 (铺满整个屏幕)
    UIView *backgroundView = [[UIView alloc] initWithFrame:window.bounds];
    backgroundView.backgroundColor = [UIColor blackColor];
    backgroundView.alpha = 0;
    [window addSubview:backgroundView];

    // 4. 创建临时的镜像图片用于动画
    UIImageView *tempImageView = [[UIImageView alloc] initWithImage:imageView.image];
    tempImageView.contentMode = UIViewContentModeScaleAspectFit;
    tempImageView.frame = self.lastImageRect; // 初始位置就是图片现在的位置
    tempImageView.userInteractionEnabled = YES;
    [window addSubview:tempImageView];

    // 5. 执行放大动画
    [UIView animateWithDuration:0.3 animations:^{
        tempImageView.frame = window.bounds; // 放大到全屏
        backgroundView.alpha = 1.0;          // 背景变黑
    }];

    // 6. 给放大后的图片添加点击手势，点击就缩小
    UITapGestureRecognizer *hideTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(hideFullImage:)];
    [tempImageView addGestureRecognizer:hideTap];
    
    // 为了能在缩小方法里找到背景视图，可以把背景存个临时变量或关联
    // 这里我们简单处理：让背景跟随图片一起消失
    objc_setAssociatedObject(tempImageView, "bgView", backgroundView, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

-(void)hideFullImage:(UITapGestureRecognizer *)tap
{
    UIImageView *tempImageView = (UIImageView *)tap.view;
    
    // 取出关联的背景视图
    UIView *backgroundView = objc_getAssociatedObject(tempImageView, "bgView");

    // 执行缩小动画
    [UIView animateWithDuration:0.3 animations:^{
        // 关键：缩回到之前记录的 lastImageRect
        tempImageView.frame = self.lastImageRect;
        backgroundView.alpha = 0;
    } completion:^(BOOL finished) {
        // 移除临时视图
        [tempImageView removeFromSuperview];
        [backgroundView removeFromSuperview];
    }];
}

#pragma mark - UIScrollViewDelegate
// 滚动结束时更新按钮选中状态
-(void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    CGFloat screenWidth =self.view.bounds.size.width;
    NSInteger currentIndex = (NSInteger)(scrollView.contentOffset.x / screenWidth);
    [self selectButtonAtIndex:currentIndex];
}

// 滚动动画结束时也更新按钮选中状态
-(void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    CGFloat screenWidth = self.view.bounds.size.width;
    NSInteger currentIndex = (NSInteger)(scrollView.contentOffset.x / screenWidth);
    [self selectButtonAtIndex:currentIndex];
}


@end
