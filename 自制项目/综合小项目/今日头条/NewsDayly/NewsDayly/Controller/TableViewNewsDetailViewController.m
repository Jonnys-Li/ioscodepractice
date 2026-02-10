//
//  TableViewNewsDetailViewController.m
//  NewsDayly
//
//  Created by zjs on 2026/1/16.
//

#import "TableViewNewsDetailViewController.h"
#import <Masonry/Masonry.h>
#import "FPSMonitor.h"
@interface TableViewNewsDetailViewController ()

@end

@implementation TableViewNewsDetailViewController
{
    GTNewsItem *_item;
}//私有变量定义_item
- (instancetype)initWithItem:(GTNewsItem *)item {
    self = [super init];
    if (self) {
        _item = item;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor whiteColor];
    self.title=_item.title;
    [self setupSubviews];
    // Do any additional setup after loading the view.
}
-(void)setupSubviews{
    // 直接在当前 view 上添加子视图，而不是创建新的 ViewController
    // 创建标题标签
    UILabel *titleLabel=[[UILabel alloc]init];
    titleLabel.text=_item.title;
    titleLabel.numberOfLines = 0;
    titleLabel.font=[UIFont boldSystemFontOfSize:20];
    [self.view addSubview:titleLabel];
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(20);
      
        make.center.equalTo(self.view);
        
    }];
    
    // 创建描述标签
    UILabel *descLabel=[[UILabel alloc]init];
    descLabel.text= @"dajsldjadlkasdjlasdjaskldjsal";
    descLabel.numberOfLines = 0;
    descLabel.font=[UIFont systemFontOfSize:16];
    descLabel.textColor=[UIColor darkGrayColor];
    [self.view addSubview:descLabel];
    [descLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.top.equalTo(titleLabel.mas_bottom).offset(16);
        make.left.right.equalTo(self.view).inset(16);
    }];
}

@end
