//
//  ViewController.m
//  NetWork
//
//  Created by zjs on 2026/2/6.
//

#import "ViewController.h"
#import "SandboxHelper.h"
#import "UserDefaultsDemo.h"
#import "KeychainHelper.h"
#import "FMDBDemo.h"
#import "DatabaseQueueDemo.h"
#import "NoteTableManager.h"
#import "NSURLSessionDemo.h"
#import "AFNetworkingManager.h"
#import "AFNetworkingManagerUsage.h"
#import "ResumableDownloadHelper.h"
#import "FileDownloadHelper.h"
#import "JSONParseDemo.h"
#import "NetworkLayerUsage.h"

static NSString * const kCellId = @"Cell";

@interface ViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSArray<NSDictionary<NSString *, NSString *> *> *rows;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"第3阶段示例";
    self.view.backgroundColor = [UIColor systemBackgroundColor];

    _rows = @[
        @{ @"title": @"Day30-31 本地存储", @"subtitle": @"沙盒 / UserDefaults / Keychain" },
        @{ @"title": @"Day32-33 数据库基础", @"subtitle": @"FMDB 增删改查 / 事务 / Queue" },
        @{ @"title": @"Day34 数据库设计与优化", @"subtitle": @"笔记表 / 索引 / 迁移" },
        @{ @"title": @"Day35 HTTP/HTTPS", @"subtitle": @"NSURLSession GET/POST" },
        @{ @"title": @"Day36 AFNetworking", @"subtitle": @"封装 GET/POST 示例" },
        @{ @"title": @"Day37-38 网络数据处理", @"subtitle": @"断点续传 / 下载 / JSON" },
        @{ @"title": @"Day39 网络层架构", @"subtitle": @"登录 / 列表 / 用户信息" },
    ];

    _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    _tableView.translatesAutoresizingMaskIntoConstraints = NO;
    _tableView.delegate = self;
    _tableView.dataSource = self;
    [self.view addSubview:_tableView];

    [NSLayoutConstraint activateConstraints:@[
        [_tableView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [_tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [_tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [_tableView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor]
    ]];

    NSLog(@"NetWork 已启动 — 点击列表项运行对应示例并查看控制台");
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _rows.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:kCellId];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:kCellId];
    }
    NSDictionary *row = _rows[indexPath.row];
    cell.textLabel.text = row[@"title"];
    cell.textLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    cell.detailTextLabel.text = row[@"subtitle"];
    cell.detailTextLabel.textColor = [UIColor secondaryLabelColor];
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSInteger row = indexPath.row;
    if (row == 0) [self runDay30_31];
    else if (row == 1) [self runDay32_33];
    else if (row == 2) [self runDay34];
    else if (row == 3) [self runDay35];
    else if (row == 4) [self runDay36];
    else if (row == 5) [self runDay37_38];
    else if (row == 6) [self runDay39];
}

#pragma mark - Day30-31 本地存储

- (void)runDay30_31 {
    NSLog(@"---------- Day30-31 本地存储 ----------");
    [SandboxHelper printSandboxPaths];
    [UserDefaultsDemo runDemo];
    NSString *service = [[NSBundle mainBundle] bundleIdentifier] ?: @"com.demo";
    [KeychainHelper saveString:@"demo_token_123" forService:service account:@"token"];
    NSString *token = [KeychainHelper stringForService:service account:@"token"];
    NSLog(@"Keychain 读取 token: %@", token);
    [self showAlert:@"Day30-31" message:@"已执行：沙盒路径、UserDefaults、Keychain。请看控制台。"];
}

#pragma mark - Day32-33 数据库基础

- (void)runDay32_33 {
    NSLog(@"---------- Day32-33 数据库基础 ----------");
    [FMDBDemo setupDatabase];
    [FMDBDemo insertName:@"测试用户" age:22];
    NSArray *list = [FMDBDemo fetchAll];
    NSLog(@"FMDB 查询结果: %@", list);
    [FMDBDemo runTransactionDemo];
    [DatabaseQueueDemo setupAndInsertInQueue];
    [DatabaseQueueDemo fetchInQueueWithCompletion:^(NSArray<NSDictionary *> *rows) {
        NSLog(@"DatabaseQueue 查询结果: %@", rows);
    }];
    [self showAlert:@"Day32-33" message:@"已执行：FMDB 建表/插入/查询/事务、Queue。请看控制台。"];
}

#pragma mark - Day34 数据库设计与优化

- (void)runDay34 {
    NSLog(@"---------- Day34 数据库设计与优化 ----------");
    NSString *path = [[NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) firstObject] stringByAppendingPathComponent:@"notes.sqlite"];
    NoteTableManager *mgr = [[NoteTableManager alloc] initWithPath:path];
    [mgr open];
    [mgr insertTitle:@"示例笔记" content:@"这是 Day34 示例内容"];
    NSArray *list = [mgr fetchNoteListLimit:10 offset:0];
    NSLog(@"NoteTableManager 列表: %@", list);
    [self showAlert:@"Day34" message:@"已执行：笔记表插入与查询。请看控制台。"];
}

#pragma mark - Day35 HTTP/HTTPS

- (void)runDay35 {
    NSLog(@"---------- Day35 HTTP/HTTPS ----------");
    [NSURLSessionDemo runGetDemo];
    [NSURLSessionDemo runPostDemo];
    [self showAlert:@"Day35" message:@"已发起 GET/POST 请求，结果请看控制台。"];
}

#pragma mark - Day36 AFNetworking

- (void)runDay36 {
    NSLog(@"---------- Day36 AFNetworking ----------");
    [AFNetworkingManagerUsage runGetExample];
    [AFNetworkingManagerUsage runPostExample];
    [self showAlert:@"Day36" message:@"已发起 AFNetworking GET/POST，结果请看控制台。"];
}

#pragma mark - Day37-38 网络数据处理

- (void)runDay37_38 {
    NSLog(@"---------- Day37-38 网络数据处理 ----------");
    [JSONParseDemo fetchJSONFromURL:[NSURL URLWithString:@"https://httpbin.org/get"] completion:^(NSDictionary *json, NSError *error) {
        if (error) {
            NSLog(@"JSON 请求失败: %@", error);
        } else {
            NSLog(@"JSON 解析结果: %@", json);
        }
    }];
    [FileDownloadHelper downloadURL:[NSURL URLWithString:@"https://httpbin.org/image/png"] saveFileName:@"demo.png" completion:^(NSString *localPath, NSError *error) {
        if (error) {
            NSLog(@"下载失败: %@", error);
        } else {
            NSLog(@"下载完成，路径: %@", localPath);
        }
    }];
    [self showAlert:@"Day37-38" message:@"已发起 JSON 请求与图片下载，结果请看控制台。"];
}

#pragma mark - Day39 网络层架构

- (void)runDay39 {
    NSLog(@"---------- Day39 网络层架构 ----------");
    [NetworkLayerUsage callLoginWithUsername:@"test" password:@"123"];
    [NetworkLayerUsage callListWithPage:1];
    [NetworkLayerUsage callUserInfo];
    [self showAlert:@"Day39" message:@"已发起登录/列表/用户信息请求，结果请看控制台。"];
}

#pragma mark - Alert

- (void)showAlert:(NSString *)title message:(NSString *)message {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

@end
