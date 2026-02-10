# SafeKeep 账本管理器

基于 SQLite + FMDB 的账本应用，演示 CRUD、事务批量导入与 FMDatabaseQueue 多线程安全。

## 运行方式

1. 已使用 CocoaPods 集成 FMDB，请用 **Xcode 打开 `Sqlite.xcworkspace`**（不要打开 .xcodeproj）。
2. 若未安装 Pod：在项目根目录执行 `pod install`，再打开 `Sqlite.xcworkspace`。
3. 选择模拟器或真机，Run。

## 功能说明

- **增删改查**：底部工具栏「+」新增；点击某行编辑；左滑删除。
- **批量导入**：「批量(无事务)」与「批量(有事务)」各插入 1000 条，弹窗显示耗时，可对比事务带来的速度差异。
- **多线程并发**：点击「后台写」开启后台持续写入；同时在主界面频繁下拉刷新列表，验证 FMDatabaseQueue 下读写不崩溃（无 EXC_BAD_ACCESS）。

## 技术要点

- **DBManager**：单例，使用 `FMDatabaseQueue` 封装所有数据库操作，不在 ViewController 中写 SQL。
- **t_bill 表**：id（主键）、amount（实数）、category、timestamp（整数）、note。
- **事务对比**：`importMassiveDataWithoutTransaction` / `importMassiveDataWithTransaction` 各插入 1000 条并返回耗时。
