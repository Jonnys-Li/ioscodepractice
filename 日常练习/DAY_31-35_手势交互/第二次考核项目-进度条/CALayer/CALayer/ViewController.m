//
//  ViewController.m
//  CALayer
//
//  Created by zjs on 2026/1/19.
//
/*
 11. 综合题：自定义环形进度条
 实现一个自定义的环形进度条，要求：
 - 使用 CAShapeLayer 绘制
 - 支持手势拖动调整进度
 - 拖动时实时更新进度显示
 */

#import "ViewController.h"

static const CGFloat kRingLineWidth = 16.0;//线的宽度
static const CGFloat kRingRadius = 80.0;//R

@interface ViewController ()
@property (nonatomic, strong) CAShapeLayer *trackLayer;      // 背景轨道
@property (nonatomic, strong) CAShapeLayer *progressLayer;  // 进度弧
@property (nonatomic, strong) UILabel *progressLabel;        // 进度文字
@property (nonatomic, assign) CGFloat progress;              //进度 0.0 ~ 1.0
@property (nonatomic, assign) CGPoint ringCenter;            // 圆心
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupRingProgress];
}
//DidlayoutsubView可以多次加载，用于更新
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self updateRingLayout];
}

- (void)setupRingProgress {
    // 圆心放在视图中心
    CGPoint center = CGPointMake(self.view.bounds.size.width/2, self.view.bounds.size.height/2 );
    self.ringCenter = center;

    // 背景轨道（灰色圆环）
    self.trackLayer = [CAShapeLayer layer];
    self.trackLayer.fillColor = [UIColor clearColor].CGColor;
    self.trackLayer.strokeColor = [UIColor colorWithWhite:0.85 alpha:1].CGColor;
    self.trackLayer.lineWidth = kRingLineWidth;
    self.trackLayer.lineCap = kCALineCapRound;
    [self.view.layer addSublayer:self.trackLayer];

    // 进度条（红色，通过 strokeEnd 表示进度）
    self.progressLayer = [CAShapeLayer layer];
    self.progressLayer.fillColor = [UIColor clearColor].CGColor;
    self.progressLayer.strokeColor = [UIColor systemRedColor].CGColor;
    self.progressLayer.lineWidth = kRingLineWidth;
    self.progressLayer.lineCap = kCALineCapRound;
    self.progressLayer.strokeStart = 0;
    self.progressLayer.strokeEnd = 0;//回到0
    [self.view.layer addSublayer:self.progressLayer];

    // 圆环路径（从顶部 12 点钟方向开始，顺时针）
    [self updateRingPath];

    // 进度标签
    self.progressLabel = [[UILabel alloc] init];
    self.progressLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightMedium];
    self.progressLabel.textColor = [UIColor darkGrayColor];
    self.progressLabel.textAlignment = NSTextAlignmentCenter;
    self.progressLabel.text = @"0%";
    [self.view addSubview:self.progressLabel];
//创建手势识别
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    [self.view addGestureRecognizer:pan];

    self.progress = 0;
}

- (void)updateRingPath {
    //顶部（-MI_PI_2）转一圈(2PI)
    CGFloat startAngle = (CGFloat)-M_PI_2;
    CGFloat endAngle = (CGFloat)(-M_PI_2 + 2.0 * M_PI);
    UIBezierPath *path = [UIBezierPath bezierPathWithArcCenter:self.ringCenter
                                                        radius:kRingRadius
                                                    startAngle:startAngle
                                                      endAngle:endAngle
                                                     clockwise:YES];
    self.trackLayer.path = path.CGPath;
    self.progressLayer.path = path.CGPath;
}

- (void)updateRingLayout {
    CGPoint center = CGPointMake(self.view.bounds.size.width/2, self.view.bounds.size.height/2 );
    self.ringCenter = center;
    [self updateRingPath];
    self.progressLayer.strokeEnd = self.progress;

    CGRect labelRect = CGRectMake(center.x - 60, center.y - 20, 120, 40);
    self.progressLabel.frame = labelRect;
}

- (void)setProgress:(CGFloat)progress {
    _progress = progress;
    self.progressLayer.strokeEnd = _progress;
    self.progressLabel.text = [NSString stringWithFormat:@"%.0f%%", _progress * 100];
}

- (void)handlePan:(UIPanGestureRecognizer *)gesture {
    CGPoint location = [gesture locationInView:self.view];
    CGFloat progress = [self progressFromPoint:location];
    [self setProgress:progress];
}

//计算触摸点位置（通过和圆心的位置计算）
- (CGFloat)progressFromPoint:(CGPoint)point {
    CGFloat dx = point.x - self.ringCenter.x;
    CGFloat dy = point.y - self.ringCenter.y;
    CGFloat angle = (CGFloat)atan2(dx, -dy);
    if (angle < 0) angle += (CGFloat)(2.0 * M_PI);
    return angle / (CGFloat)(2.0 * M_PI);
}

@end
