#import "ViewController.h"
#import "ClockView.h"


@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    ClockView *clock=[[ClockView alloc]initWithFrame:CGRectMake(0, 0, 300, 300)];
    clock.center=self.view.center;
    [self.view addSubview:clock];
    
    [clock startClock];
}


@end
