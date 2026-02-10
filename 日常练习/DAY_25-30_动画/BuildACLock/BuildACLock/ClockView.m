#import "ClockView.h"

@interface ClockView ()

@property (nonatomic, strong) CALayer *hourHand;
@property (nonatomic, strong) CALayer *minHand;
@property (nonatomic, strong) CALayer *secHand;

@end

@implementation ClockView

// 统一初始化入口
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    CGFloat radius = self.bounds.size.width / 2;
    
    // 1. 设置表盘样式
    self.layer.cornerRadius = radius;
    self.layer.borderWidth = 3;
    self.layer.borderColor = [UIColor blackColor].CGColor;
    self.backgroundColor = [UIColor whiteColor];
    
    // 2. 绘制数字
    for (int i = 1; i <= 12; i++) {
        UILabel *numLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 30, 30)];
        numLabel.text = [NSString stringWithFormat:@"%d", i];
        numLabel.textAlignment = NSTextAlignmentCenter;
        numLabel.font = [UIFont boldSystemFontOfSize:radius * 0.13]; // 按比例缩放字体
        
        CGFloat angle = (i * 30 - 90) * M_PI / 180.0;
        CGFloat labelX = radius + (radius - 25) * cos(angle);
        CGFloat labelY = radius + (radius - 25) * sin(angle);
        
        numLabel.center = CGPointMake(labelX, labelY);
        [self addSubview:numLabel];
    }
    
    // 3. 创建指针 (位置设在自己的中心，即 radius)
    CGPoint centerPoint = CGPointMake(radius, radius);
    self.hourHand = [self createHandWithWidth:6 height:radius * 0.4 color:[UIColor blackColor] center:centerPoint];
    self.minHand = [self createHandWithWidth:4 height:radius * 0.6 color:[UIColor grayColor] center:centerPoint];
    self.secHand = [self createHandWithWidth:2 height:radius * 0.8 color:[UIColor redColor] center:centerPoint];
}

- (CALayer *)createHandWithWidth:(CGFloat)width height:(CGFloat)height color:(UIColor *)color center:(CGPoint)center {
    CALayer *hand = [CALayer layer];
    hand.backgroundColor = color.CGColor;
    hand.bounds = CGRectMake(0, 0, width, height);
    hand.position = center;
    hand.anchorPoint = CGPointMake(0.5, 1);
    [self.layer addSublayer:hand];
    return hand;
}

- (void)startClock {
    CADisplayLink *link = [CADisplayLink displayLinkWithTarget:self selector:@selector(updateTime)];
    [link addToRunLoop:[NSRunLoop mainRunLoop] forMode:NSDefaultRunLoopMode];
}

- (void)updateTime {
    NSCalendar *calendar = [NSCalendar currentCalendar];
    NSUInteger units = NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    NSDateComponents *cmp = [calendar components:units fromDate:[NSDate date]];
    
    CGFloat secAngle = cmp.second * (360.0 / 60.0) * M_PI / 180.0;
    CGFloat minAngle = (cmp.minute + cmp.second/60.0) * (360.0 / 60.0) * M_PI / 180.0;
    CGFloat hourAngle = (cmp.hour + cmp.minute/60.0) * (360.0 / 12.0) * M_PI / 180.0;
    
    self.secHand.transform = CATransform3DMakeRotation(secAngle, 0, 0, 1);
    self.minHand.transform = CATransform3DMakeRotation(minAngle, 0, 0, 1);
    self.hourHand.transform = CATransform3DMakeRotation(hourAngle, 0, 0, 1);
}

@end
