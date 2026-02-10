#import "ViewController.h"
#import "LBWButton.h"


@interface ViewController()
@property(nonatomic,strong)UIScrollView *scrollView;
@property(nonatomic,strong)UIView *targetView;
@property(nonatomic,strong)UILabel *logLabel;
@property(nonatomic,strong)NSMutableString *logText;
@end
@implementation ViewController

-(void)viewDidLoad
{
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor whiteColor];
    
    self.logText=[NSMutableString string];
    [self setupScrollView];
    [self setupGestureDemo];
    [self setupHitTestDemo];
    [self setupGestureConflictDemo];
    
}
-(void)setupScrollView
{
    self.scrollView=[[UIScrollView alloc]initWithFrame:self.view.bounds];
    self.scrollView.contentSize=CGSizeMake(self.view.bounds.size.width, 1500);
    [self.view addSubview:self.scrollView];
    
}
-(void)setupHitTestDemo
{
    UILabel *titleLabel=[[UILabel alloc]initWithFrame:CGRectMake(20, 20, 300, 30)];
    titleLabel.text=@"自定义的HitTest";
    titleLabel.font=[UIFont systemFontOfSize:16];
    [self.scrollView addSubview:titleLabel];
    
    //普通视图（点击区域小）
    UIView *normalView=[[UIView alloc]initWithFrame:CGRectMake(20, 60, 100, 100)];
    normalView.backgroundColor=[UIColor redColor];
    UITapGestureRecognizer *normalTap=[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(NormalTap)];
    [normalView addGestureRecognizer:normalTap];
    [self.scrollView addSubview:normalView];
    
}
-(void)setupGestureDemo
{
    
}
-(void)setupGestureConflictDemo
{
    
}
  -(void)NormalTap
{
    UITapGestureRecognizer *normalTap=[[UITapGestureRecognizer alloc]init];
    
    [self.logText appendFormat:@"%@\n",normalTap];
}
@end
