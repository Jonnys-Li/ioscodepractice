#import <UIKit/UIKit.h>

// --- 这里是接口声明，包含了编译器报错找不到的那些属性 ---
@interface GooeyBadgeView : UIView

@property (nonatomic, strong) UIButton *badgeButton;
@property (nonatomic, strong) CAShapeLayer *shapeLayer;

@end

// --- 这里是具体实现 ---
@implementation GooeyBadgeView {
    UIView *_backView;
    CGFloat _maxDistance;
    CGFloat _backViewRadius;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    _maxDistance = 150.0;
    _backViewRadius = 10.0;
    
    // 1. 初始背景圆
    _backView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, _backViewRadius * 2, _backViewRadius * 2)];
    _backView.center = CGPointMake(self.bounds.size.width/2, self.bounds.size.height/2);
    _backView.backgroundColor = [UIColor redColor];
    _backView.layer.cornerRadius = _backViewRadius;
    [self addSubview:_backView];
    
    // 2. 粘性路径层
    self.shapeLayer = [CAShapeLayer layer];
    self.shapeLayer.fillColor = [UIColor redColor].CGColor;
    [self.layer insertSublayer:self.shapeLayer below:_backView.layer];
    
    // 3. 拖拽红点
    self.badgeButton = [[UIButton alloc] initWithFrame:CGRectMake(0, 0, 24, 24)];
    self.badgeButton.center = _backView.center;
    self.badgeButton.backgroundColor = [UIColor redColor];
    self.badgeButton.layer.cornerRadius = 12;
    self.badgeButton.titleLabel.font = [UIFont systemFontOfSize:12];
    [self.badgeButton setTitle:@"99+" forState:UIControlStateNormal];
    [self addSubview:self.badgeButton];
    
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    [self.badgeButton addGestureRecognizer:pan];
}

- (void)handlePan:(UIPanGestureRecognizer *)gesture {
    CGPoint panPoint = [gesture locationInView:self];
    
    if (gesture.state == UIGestureRecognizerStateChanged) {
        self.badgeButton.center = panPoint;
        CGFloat dist = [self distanceBetweenPoint:self.badgeButton.center andPoint:_backView.center];
        
        if (dist < _maxDistance) {
            CGFloat scale = 1 - (dist / _maxDistance);
            _backView.transform = CGAffineTransformMakeScale(scale, scale);
            _backView.hidden = NO;
            [self drawBezierPathWithDistance:dist];
        } else {
            _backView.hidden = YES;
            self.shapeLayer.path = nil;
        }
    }
    else if (gesture.state == UIGestureRecognizerStateEnded ||
             gesture.state == UIGestureRecognizerStateCancelled) {
        
        CGFloat dist = [self distanceBetweenPoint:self.badgeButton.center andPoint:_backView.center];
        
        if (dist < _maxDistance) {
            self.shapeLayer.path = nil;
            [UIView animateWithDuration:0.5 delay:0 usingSpringWithDamping:0.4 initialSpringVelocity:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
                self.badgeButton.center = self->_backView.center;
                self->_backView.transform = CGAffineTransformIdentity;
            } completion:nil];
        } else {
            // 触发代码实现的爆炸动画
            [self playExplosionAnimationAtPoint:self.badgeButton.center];
            
            [self.badgeButton removeFromSuperview];
            self.hidden = YES;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self removeFromSuperview];
            });
        }
    }
}

#pragma mark - 粒子爆炸动画 (CAEmitterLayer)

- (void)playExplosionAnimationAtPoint:(CGPoint)point {
    CAEmitterLayer *emitter = [CAEmitterLayer layer];
    emitter.emitterPosition = point;
    emitter.emitterSize = CGSizeMake(10, 10);
    emitter.emitterMode = kCAEmitterLayerOutline;
    emitter.emitterShape = kCAEmitterLayerCircle;
    
    CAEmitterCell *cell = [CAEmitterCell emitterCell];
    cell.name = @"explosion";
    cell.alphaSpeed = -0.12;
    cell.lifetime = 0.8;
    cell.birthRate = 200;
    cell.velocity = 120;
    cell.velocityRange = 60;
    cell.emissionRange = M_PI * 2;
    cell.scale = 0.08;
    cell.scaleRange = 0.04;
    cell.scaleSpeed = -0.06;
    
    // 渲染粒子纹理
    cell.contents = (__bridge id)[self drawCircleImage].CGImage;
    
    emitter.emitterCells = @[cell];
    [self.superview.layer addSublayer:emitter];
    
    // 瞬发爆裂效果
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        emitter.birthRate = 0;
    });
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [emitter removeFromSuperlayer];
    });
}

- (UIImage *)drawCircleImage {
    CGRect rect = CGRectMake(0, 0, 10, 10);
    UIGraphicsBeginImageContextWithOptions(rect.size, NO, 0);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSetFillColorWithColor(context, [UIColor redColor].CGColor);
    CGContextFillEllipseInRect(context, rect);
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return img;
}

#pragma mark - 路径计算

- (void)drawBezierPathWithDistance:(CGFloat)distance {
    CGPoint center1 = _backView.center;
    CGPoint center2 = self.badgeButton.center;
    CGFloat r1 = _backView.frame.size.width / 2;
    CGFloat r2 = self.badgeButton.frame.size.width / 2;
    CGFloat d = distance;
    
    CGFloat sinTheta = (center2.x - center1.x) / d;
    CGFloat cosTheta = (center2.y - center1.y) / d;
    
    CGPoint pointA = CGPointMake(center1.x - r1 * cosTheta, center1.y + r1 * sinTheta);
    CGPoint pointB = CGPointMake(center1.x + r1 * cosTheta, center1.y - r1 * sinTheta);
    CGPoint pointC = CGPointMake(center2.x + r2 * cosTheta, center2.y - r2 * sinTheta);
    CGPoint pointD = CGPointMake(center2.x - r2 * cosTheta, center2.y + r2 * sinTheta);
    CGPoint controlPoint = CGPointMake(center1.x + (center2.x - center1.x) * 0.5,
                                       center1.y + (center2.y - center1.y) * 0.5);
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:pointA];
    [path addQuadCurveToPoint:pointD controlPoint:controlPoint];
    [path addLineToPoint:pointC];
    [path addQuadCurveToPoint:pointB controlPoint:controlPoint];
    [path closePath];
    self.shapeLayer.path = path.CGPath;
}

- (CGFloat)distanceBetweenPoint:(CGPoint)p1 andPoint:(CGPoint)p2 {
    return sqrt(pow(p1.x - p2.x, 2) + pow(p1.y - p2.y, 2));
}

@end
