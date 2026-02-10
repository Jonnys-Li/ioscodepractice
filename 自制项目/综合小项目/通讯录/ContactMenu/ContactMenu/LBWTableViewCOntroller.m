
#import "LBWTableViewCOntroller.h"
#import "LBWContact.h"
#import "LBWContactGroup.h"
#import "LBWDetailViewController.h"
#import "LBWContactCellTableViewCell.h"

// 1. 使用静态常量定义重用标识符，避免硬编码字符串写错
static NSString * const kContactCellID = @"contact";

@interface LBWTableViewCOntroller ()

// 优化：使用 copy 修饰不可变数组，防止外部修改原数组影响数据源
@property (nonatomic, copy) NSArray<LBWContactGroup *> *groups;

@end

@implementation LBWTableViewCOntroller

#pragma mark - Life Cycle

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupBaseConfig];
    [self setupTableView];
    [self setupSortedData];
}

#pragma mark - Setup Methods

- (void)setupBaseConfig {
    // 保护：如果 userName 为空，显示默认标题
    NSString *name = self.userName.length > 0 ? self.userName : @"我";
    self.title = [NSString stringWithFormat:@"%@ 的列表", name];
    self.view.backgroundColor = [UIColor whiteColor];
}

- (void)setupTableView {
    // 注册自定义 Cell
    [self.tableView registerClass:[LBWContactCellTableViewCell class] forCellReuseIdentifier:kContactCellID];
    
    // 设置 UI 样式
    self.tableView.rowHeight = 60;
    self.tableView.separatorInset = UIEdgeInsetsMake(0, 60, 0, 0);
    
    // 技巧：去掉 TableView 底部多余的空白分割线
    self.tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectZero];
    
    // 索引栏颜色优化（可选）
    self.tableView.sectionIndexColor = [UIColor darkGrayColor];
    self.tableView.sectionIndexBackgroundColor = [UIColor clearColor];
}

#pragma mark - Data Logic

- (void)setupSortedData {
    // 1. 模拟原始数据
    NSArray *dictArray = @[
        @{@"name": @"张三", @"phoneNumber": @"13800138000"},
        @{@"name": @"李四", @"phoneNumber": @"13900139000"},
        @{@"name": @"王五", @"phoneNumber": @"13700137000"},
        @{@"name": @"阿强", @"phoneNumber": @"13600136000"},
        @{@"name": @"阿珍", @"phoneNumber": @"13500135000"},
        @{@"name": @"白居易", @"phoneNumber": @"10001"},
        @{@"name": @"刘德华", @"phoneNumber": @"10002"},
        @{@"name": @"周杰伦", @"phoneNumber": @"10003"},
        @{@"name": @"Siri", @"phoneNumber": @"99999"}
    ];
    
    // 快速字典转模型
    NSMutableArray *allContacts = [NSMutableArray arrayWithCapacity:dictArray.count];
    for (NSDictionary *dict in dictArray) {
        [allContacts addObject:[LBWContact contactWithDict:dict]];
    }

    // 2. 利用系统工具 UILocalizedIndexedCollation 进行分组排序
    UILocalizedIndexedCollation *collation = [UILocalizedIndexedCollation currentCollation];
    
    // 获取索引标题数量 (A-Z...#)
    NSInteger sectionCount = collation.sectionTitles.count;
    NSMutableArray<NSMutableArray *> *newSectionsArray = [NSMutableArray arrayWithCapacity:sectionCount];
    
    // 初始化二维数组容器
    for (int i = 0; i < sectionCount; i++) {
        [newSectionsArray addObject:[NSMutableArray array]];
    }

    // 分组逻辑
    for (LBWContact *contact in allContacts) {
        // 自动计算联系人应该属于哪个拼音首字母分区
        NSInteger sectionNumber = [collation sectionForObject:contact collationStringSelector:@selector(name)];
        [newSectionsArray[sectionNumber] addObject:contact];
    }

    // 3. 封装最终的 Group Model，并剔除空分组
    NSMutableArray *finalGroups = [NSMutableArray array];
    [newSectionsArray enumerateObjectsUsingBlock:^(NSMutableArray *obj, NSUInteger idx, BOOL *stop) {
        if (obj.count > 0) {
            // 对每组内部进行 A-Z 排序（防止同字母组内乱序）
            NSArray *sortedArray = [collation sortedArrayFromArray:obj collationStringSelector:@selector(name)];
            
            LBWContactGroup *group = [[LBWContactGroup alloc] init];
            group.title = collation.sectionTitles[idx];
            group.contacts = sortedArray;
            [finalGroups addObject:group];
        }
    }];
    
    self.groups = finalGroups;
    [self.tableView reloadData];
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.groups.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    // 增加防御性判断
    return self.groups.count > section ? self.groups[section].contacts.count : 0;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.groups[section].title;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    // 进入复用池
    LBWContactCellTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:kContactCellID forIndexPath:indexPath];
    
    // 获取对应模型
    LBWContactGroup *group = self.groups[indexPath.section];
    LBWContact *contact = group.contacts[indexPath.row];
    // 设置数据，触发 cell 内部更新
    cell.contact = contact;
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    
    return cell;
}
#pragma mark - TableView Editing (侧滑删除)

// 1. 询问是否允许编辑（默认是 YES，不写也可以，但写了更规范）
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    return YES;
}

// 2. 处理删除动作
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        // --- 第一步：处理数据源 ---
        // 拿到对应的组模型
        LBWContactGroup *group = self.groups[indexPath.section];
        
        // 将不可变数组转为可变数组进行删除
        NSMutableArray *tempContacts = [group.contacts mutableCopy];
        [tempContacts removeObjectAtIndex:indexPath.row];
        // 重新赋值回模型
        group.contacts = [tempContacts copy];
        
        // --- 第二步：处理 UI 刷新 ---
        if (group.contacts.count == 0) {
            // 如果这组没人了，把整个组从数据源删掉
            NSMutableArray *tempGroups = [self.groups mutableCopy];
            [tempGroups removeObjectAtIndex:indexPath.section];
            self.groups = [tempGroups copy];
            
            // 动画删除整个 Section
            [tableView deleteSections:[NSIndexSet indexSetWithIndex:indexPath.section]
                     withRowAnimation:UITableViewRowAnimationFade];
        } else {
            // 否则只删除这一行
            [tableView deleteRowsAtIndexPaths:@[indexPath]
                             withRowAnimation:UITableViewRowAnimationFade];
        }
    }
}

// 3. 修改删除按钮文字
- (NSString *)tableView:(UITableView *)tableView titleForDeleteConfirmationButtonForRowAtIndexPath:(NSIndexPath *)indexPath {
    return @"删除";
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // 1. 立即反选，提升视觉体验
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    // 2. 拿到选中的模型
    LBWContact *selectedContact = self.groups[indexPath.section].contacts[indexPath.row];
    
    // 3. 页面跳转
    LBWDetailViewController *detailVC = [[LBWDetailViewController alloc] init];
    detailVC.contact = selectedContact;
    [detailVC setHidesBottomBarWhenPushed:YES]; // 如果有 TabBar，跳转时自动隐藏
    [self.navigationController pushViewController:detailVC animated:YES];
}

#pragma mark - TableView Index (右侧导航索引)

- (NSArray<NSString *> *)sectionIndexTitlesForTableView:(UITableView *)tableView {
    // 使用 KVC 快速提取分组标题
    return [self.groups valueForKeyPath:@"title"];
}

- (NSInteger)tableView:(UITableView *)tableView sectionForSectionIndexTitle:(NSString *)title atIndex:(NSInteger)index {
    // 点击索引自动定位
    return index;
}

@end
