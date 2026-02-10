//
//  ViewController.m
//  shackImg
//
//  Created by zjs on 2026/1/19.
//
#import "ViewController.h"
#define angle2Rad(angle) ((angle) /180.0 * M_PI)
@interface ViewController ()
@property (nonatomic ,strong) UIImageView *imgView;
@property (nonatomic,strong) UIImage *img;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupView];
    // Do any additional setup after loading the view.
}

-(void) setupView{
    self.img=[UIImage systemImageNamed:@"house.fill"];
    self.imgView=[[UIImageView alloc]initWithImage:self.img];
    self.imgView.frame=self.view.bounds;
    self.imgView.tintColor=[UIColor redColor];
    self.imgView.backgroundColor=[UIColor whiteColor];
    self.imgView.contentMode=UIViewContentModeScaleAspectFit;
    [self.view addSubview:self.imgView];
}
-(void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    //1.创建一个动画对象
    CAKeyframeAnimation *anim =[CAKeyframeAnimation animation];
    anim.keyPath=@"transform.rotation";
    anim.values=@[@(angle2Rad(-5)),@(angle2Rad(5))];
    anim.repeatCount=MAXFLOAT;
    anim.duration=0.25;
    anim.autoreverses=YES;
    [self.imgView.layer addAnimation:anim forKey:nil];
}
@end
