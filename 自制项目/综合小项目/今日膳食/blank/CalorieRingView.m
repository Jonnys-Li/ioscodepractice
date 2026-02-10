//
//  CalorieRingView.m
//  FastingTracker
//
//  Created by zjs on 2025/12/23.
//

#import "CalorieRingView.h"

#define DEGREES_TO_RADIANS(degrees) ((degrees) * M_PI / 180.0)
IB_DESIGNABLE
@interface CalorieRingView ()

@property (nonatomic, strong) CAShapeLayer *backgroundLayer;
@property (nonatomic, strong) CAShapeLayer *progressLayer;

@end

@implementation CalorieRingView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupLayers];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self setupLayers];
    }
    return self;
}

- (void)setupLayers {
    // 背景圆环层
    self.backgroundLayer = [CAShapeLayer layer];
    self.backgroundLayer.fillColor = [UIColor clearColor].CGColor;
    self.backgroundLayer.strokeColor = [UIColor systemGray6Color].CGColor;
    self.backgroundLayer.lineWidth = 15.0;
    self.backgroundLayer.lineCap = kCALineCapRound;
    [self.layer addSublayer:self.backgroundLayer];
    
    // 进度圆环层
    self.progressLayer = [CAShapeLayer layer];
    self.progressLayer.fillColor = [UIColor clearColor].CGColor;
    self.progressLayer.strokeColor = [UIColor systemGreenColor].CGColor;
    self.progressLayer.lineWidth = 15.0;
    self.progressLayer.lineCap = kCALineCapRound;
    self.progressLayer.strokeEnd = 0.0;
    [self.layer addSublayer:self.progressLayer];
    
    _progress = 0.0;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    // 1. 获取当前视图的实际尺寸（即红色区域的尺寸）
    CGRect bounds = self.bounds;
    
    // 2. 重新计算圆心：必须是当前视图中心
    CGPoint center = CGPointMake(CGRectGetMidX(bounds), CGRectGetMidY(bounds));
    
    // 3. 重新计算半径：确保圆环不会超出容器高度
    // 取宽和高较小值的一半，再减去线宽
    CGFloat radius = (MIN(bounds.size.width, bounds.size.height) - self.backgroundLayer.lineWidth) / 2.0;
    
    // 4. 重新设置路径
    UIBezierPath *path = [UIBezierPath bezierPathWithArcCenter:center
                                                        radius:radius
                                                    startAngle:DEGREES_TO_RADIANS(-220)
                                                      endAngle:DEGREES_TO_RADIANS(40)
                                                     clockwise:YES];
    
    // 5. 更新 Layer
    self.backgroundLayer.path = path.CGPath;
    self.progressLayer.path = path.CGPath;
}

- (void)updatePaths {
    // 圆环是半圆形，绘制在视图的上方
    // 中心点应该在视图宽度的中心，高度的25%处（上方）
    CGPoint center = CGPointMake(self.bounds.size.width / 2, self.bounds.size.height * 0.25);
    // 半径应该是视图宽度和高度中较小的一个，减去一些边距
    CGFloat maxRadius = MIN(self.bounds.size.width, self.bounds.size.height * 0.8) / 2;
    CGFloat radius = maxRadius - 10; // 留出边距
    
    // 绘制半圆：从左侧(180度)到右侧(0度)，在上方
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path addArcWithCenter:center
                    radius:radius
                startAngle:DEGREES_TO_RADIANS(180)
                  endAngle:DEGREES_TO_RADIANS(0)
                 clockwise:YES];
    
    self.backgroundLayer.path = path.CGPath;
    self.progressLayer.path = path.CGPath;
}
// CalorieRingView.m

- (void)setProgress:(CGFloat)progress {
    _progress = MAX(0.0, MIN(1.0, progress));
    [self setProgress:_progress animated:YES];
}

- (void)setProgress:(CGFloat)progress animated:(BOOL)animated {
    _progress = MAX(0.0, MIN(1.0, progress));
    
    if (animated) {
        CABasicAnimation *animation = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
        animation.fromValue = @(self.progressLayer.strokeEnd);
        animation.toValue = @(_progress);
        animation.duration = 1;
        animation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
        self.progressLayer.strokeEnd = _progress;
        [self.progressLayer addAnimation:animation forKey:@"progressAnimation"];
    } else {
        self.progressLayer.strokeEnd = _progress;
    }
}

@end

