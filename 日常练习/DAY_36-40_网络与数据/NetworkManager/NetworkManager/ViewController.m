//
//  ViewController.m
//  NetworkManager
//
//  Created by zjs on 2026/1/16.
//
#import "NetWorkManager.h"
#import "ViewController.h"

@interface ViewController ()
@property(nonatomic,strong)UILabel *contentLabel;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    [self LoadData];
    
    
    // Do any additional setup after loading the view.
}
-(void)setupUI{
    self.contentLabel=[[UILabel alloc]init];
    self.contentLabel.text=@"正在加载";
    [self.view addSubview:self.contentLabel];
}
-(void)LoadData{
    //避免强引用
    __weak typeof(self) weakSelf=self;
    [[NetWorkManager sharedManager]fetchDataWithUrl:@"https://api.test.com/info" success:^(NSDictionary *ressult) {
        __strong typeof(weakSelf) strongSelf=weakSelf;
        if (strongSelf) {
            strongSelf.contentLabel.text=ressult[@"title"];
            NSLog(@"UI已经刷新");
        }
    }failure:^(NSError *error)
     {
        __strong typeof(weakSelf) strongSelf=weakSelf;
        if(strongSelf)
        {
            strongSelf.contentLabel.text=@"加载失败";
            NSLog(@"错误信息: %@",error.localizedDescription);
        }
    }];
}
@end
