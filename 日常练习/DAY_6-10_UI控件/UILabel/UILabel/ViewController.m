//
//  ViewController.m
//  UILabel
//
//  Created by zjs on 2025/12/22.
//

#import "ViewController.h"

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    //1.1创建UILabel对象
    UILabel *label=[[UILabel alloc]init];
    //1.2设置frame
    label.frame=CGRectMake(100,100,100,75);
    //1.3设置背景颜色
    label.backgroundColor=[UIColor redColor];
    //1.4设置文字
    label.text=@"wo shi le!";
    //1.5居中
    label.textAlignment=NSTextAlignmentCenter;
    //1.6设置字体大小
    label.font=[UIFont systemFontOfSize:20.f];
    label.font=[UIFont boldSystemFontOfSize:25.f];
    label.font=[UIFont italicSystemFontOfSize:20.f];
    //1.7设置文字的颜色
    label.textColor=[UIColor whiteColor];
    //1.8 设置阴影（默认是有值）
    label.shadowColor=[UIColor blueColor];
    label.shadowOffset=CGSizeMake(-2, 1);
    //1.9设置行数（0:自动换行）
    label.numberOfLines=0;
    //1.9显示模式
    label.lineBreakMode=NSLineBreakByWordWrapping;
    /*
     NSLineBreakWordWrapping=0; //Wrap at word Boundaries, default
     NSLineBreakCharWrapping,//Wrap at character boundaries
     NSLineBreakByCliping,//simpky clip
     NSLineBreakByTruncatingHead,//Truncate at head of line:"...wxyz"
     NSlineBreakByTruncatingTail,//Truncate at tail of line:"abcd..."
     NSLineBreakByTruncatingMiddle//truncate middle of line:"ab...yz"
     */
    
    // Do any additional setup after loading the view.
    [self.view addSubview:label];
}


@end
