#import "ViewController.h"
#import "DBManager.h"
#import "Bill.h"
#import <Masonry/Masonry.h>

@interface ViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray<Bill *> *bills;
@property (nonatomic, strong) UIRefreshControl *refreshControl;
@property (nonatomic, assign) BOOL backgroundWriting;
@property (nonatomic, strong) dispatch_queue_t backgroundWriteQueue;

// 顶部按钮声明
@property (nonatomic, strong) UIButton *refreshBtn;
@property (nonatomic, strong) UIButton *batchNoTransactionBtn;
@property (nonatomic, strong) UIButton *batchWithTransactionBtn;
@property (nonatomic, strong) UIButton *backgroundBtn;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"SafeKeep 账本";
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    
    // 1. 初始化基础数据
    _bills = @[];
    _backgroundWriteQueue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);

    // 2. 【核心修复】必须先初始化控件，再进行布局
    [self setupTableView];
    [self setupHeaderView];
    [self setupToolbar];
    
    // 3. 最后加载数据
    [self loadBills];
}

#pragma mark - UI Setup

- (void)setupTableView {
    _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    _tableView.delegate = self;
    _tableView.dataSource = self;
    _tableView.tableFooterView = [UIView new]; // 消除多余空行
    [self.view addSubview:_tableView];
    
    _refreshControl = [[UIRefreshControl alloc] init];
    [_refreshControl addTarget:self action:@selector(onRefresh) forControlEvents:UIControlEventValueChanged];
    _tableView.refreshControl = _refreshControl;
}

- (void)setupHeaderView {
    // 初始化按钮
    self.refreshBtn = [self createButtonWithTitle:@"刷新" action:@selector(onRefresh)];
    self.batchNoTransactionBtn = [self createButtonWithTitle:@"批量(无)" action:@selector(onBatchWithoutTransaction)];
    self.batchWithTransactionBtn = [self createButtonWithTitle:@"批量(有)" action:@selector(onBatchWithTransaction)];
    self.backgroundBtn = [self createButtonWithTitle:@"后台写" action:@selector(onToggleBackgroundWrite)];

    // 创建 StackView
    UIStackView *stackView = [[UIStackView alloc] init];
    stackView.axis = UILayoutConstraintAxisHorizontal;
    stackView.distribution = UIStackViewDistributionFillEqually;
    stackView.spacing = 8;
    [self.view addSubview:stackView];
    
    [stackView addArrangedSubview:self.refreshBtn];
    [stackView addArrangedSubview:self.batchNoTransactionBtn];
    [stackView addArrangedSubview:self.batchWithTransactionBtn];
    [stackView addArrangedSubview:self.backgroundBtn];
    
    // 布局 StackView (顶部)
    [stackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(10);
        make.left.equalTo(self.view).offset(10);
        make.right.equalTo(self.view).offset(-10);
        make.height.mas_equalTo(40);
    }];
    
    // 布局 TableView (衔接在 StackView 下面)
    [_tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(stackView.mas_bottom).offset(10);
        make.left.right.bottom.equalTo(self.view);
    }];
}

// 辅助方法：快速创建按钮
- (UIButton *)createButtonWithTitle:(NSString *)title action:(SEL)selector {
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeSystem];
    [btn setTitle:title forState:UIControlStateNormal];
    btn.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    btn.backgroundColor = [UIColor secondarySystemBackgroundColor];
    btn.layer.cornerRadius = 8;
    [btn addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside];
    return btn;
}

- (void)setupToolbar {
    // 保留原有的右侧 Add 按钮
    UIBarButtonItem *addItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAdd target:self action:@selector(onAdd)];
    self.navigationItem.rightBarButtonItem = addItem;

    // 添加左侧“清空”按钮
    UIBarButtonItem *clearItem = [[UIBarButtonItem alloc] initWithTitle:@"清空全部"
                                                                  style:UIBarButtonItemStylePlain
                                                                 target:self
                                                                 action:@selector(onClearAll)];
    clearItem.tintColor = [UIColor systemRedColor]; // 红色提醒危险操作
    self.navigationItem.leftBarButtonItem = clearItem;
}

#pragma mark - Data Logic

- (void)loadBills {
    // 考核点：FMDB 查询
    self.bills = [[DBManager sharedManager] allBills];
    [self.tableView reloadData];
}

- (void)onRefresh {
    [self loadBills];
    [self.refreshControl endRefreshing];
}

- (void)onAdd {
    [self showEditAlertWithBill:nil];
}
// 实现清空逻辑
- (void)onClearAll {
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"确定清空吗？"
                                                                message:@"此操作将删除所有记录并重置计时。"
                                                         preferredStyle:UIAlertControllerStyleActionSheet];
    
    [ac addAction:[UIAlertAction actionWithTitle:@"清空" style:UIAlertActionStyleDestructive handler:^(UIAlertAction * _Nonnull action) {
        
        // 异步执行删除，避免数据量大时卡死 UI
        dispatch_async(dispatch_get_global_queue(0, 0), ^{
            NSTimeInterval t = [[DBManager sharedManager] deleteAllBillsWithTransaction];
            
            dispatch_async(dispatch_get_main_queue(), ^{
                [self loadBills]; // 刷新 UI
                // 像批量插入一样显示耗时
                [self showAlert:[NSString stringWithFormat:@"清空全部数据耗时：%.4f秒", t]];
            });
        });
        
    }]];
    
    [ac addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
}
- (void)onBatchWithoutTransaction {
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        NSTimeInterval t = [[DBManager sharedManager] importMassiveDataWithoutTransaction];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self loadBills];
            [self showAlert:[NSString stringWithFormat:@"无事务插入1000条耗时：%.3f秒", t]];
        });
    });
}

- (void)onBatchWithTransaction {
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        NSTimeInterval t = [[DBManager sharedManager] importMassiveDataWithTransaction];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self loadBills];
            [self showAlert:[NSString stringWithFormat:@"有事务插入1000条耗时：%.3f秒", t]];
        });
    });
}

- (void)onToggleBackgroundWrite {
    self.backgroundWriting = !self.backgroundWriting;
    if (self.backgroundWriting) {
        [self showAlert:@"已开启后台随机写入"];
        [self startBackgroundWriting];
    } else {
        [self showAlert:@"已停止后台写入"];
    }
}

- (void)startBackgroundWriting {
    if (!self.backgroundWriting) return;
    __weak typeof(self) wself = self;
    dispatch_async(self.backgroundWriteQueue, ^{
        [[DBManager sharedManager] backgroundWriteOneBillWithCompletion:^{
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [wself startBackgroundWriting];
            });
        }];
    });
}

#pragma mark - Helper & Alert

- (void)showAlert:(NSString *)message {
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:@"提示" message:message preferredStyle:UIAlertControllerStyleAlert];
    [ac addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:ac animated:YES completion:nil];
}

- (void)showEditAlertWithBill:(Bill *)bill {
    BOOL isEdit = (bill != nil);
    UIAlertController *ac = [UIAlertController alertControllerWithTitle:isEdit ? @"编辑账单" : @"新增账单" message:nil preferredStyle:UIAlertControllerStyleAlert];
    
    [ac addTextFieldWithConfigurationHandler:^(UITextField *tf) { tf.placeholder = @"金额"; tf.keyboardType = UIKeyboardTypeDecimalPad; if(bill) tf.text = @(bill.amount).stringValue; }];
    [ac addTextFieldWithConfigurationHandler:^(UITextField *tf) { tf.placeholder = @"类别"; if(bill) tf.text = bill.category; }];
    [ac addTextFieldWithConfigurationHandler:^(UITextField *tf) { tf.placeholder = @"备注"; if(bill) tf.text = bill.note; }];

    [ac addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    [ac addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        double amount = [ac.textFields[0].text doubleValue];
        NSString *cat = ac.textFields[1].text ?: @"其他";
        NSString *note = ac.textFields[2].text ?: @"";
        NSInteger ts = (NSInteger)[[NSDate date] timeIntervalSince1970];
        
        if (isEdit) {
            [[DBManager sharedManager] updateBillWithId:bill.billId amount:amount category:cat timestamp:ts note:note];
        } else {
            [[DBManager sharedManager] insertBillWithAmount:amount category:cat timestamp:ts note:note];
        }
        [self loadBills];
    }]];
    [self presentViewController:ac animated:YES completion:nil];
}

#pragma mark - TableView Delegate & DataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.bills.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"BillCell"];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"BillCell"];
    
    Bill *b = self.bills[indexPath.row];
    cell.textLabel.text = [NSString stringWithFormat:@"¥ %.2f [%@]", b.amount, b.category];
    cell.detailTextLabel.text = b.note;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self showEditAlertWithBill:self.bills[indexPath.row]];
}

- (UISwipeActionsConfiguration *)tableView:(UITableView *)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath {
    UIContextualAction *delete = [UIContextualAction contextualActionWithStyle:UIContextualActionStyleDestructive title:@"删除" handler:^(UIContextualAction *action, UIView *sourceView, void (^ch)(BOOL)) {
        [[DBManager sharedManager] deleteBillWithId:self.bills[indexPath.row].billId];
        [self loadBills];
        ch(YES);
    }];
    return [UISwipeActionsConfiguration configurationWithActions:@[delete]];
}

@end
