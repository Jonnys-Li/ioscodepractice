# 第3阶段示例代码总览

本目录为**第3阶段：数据持久化与网络编程**的配套示例，按学习天数组织。每个子目录内含 README，说明该单元示例内容与使用方式。

## 目录与对应考点

| 目录 | 对应天数 | 主要内容 |
|------|----------|----------|
| [Day30_31_LocalStorage](Day30_31_LocalStorage/) | 30-31 | 沙盒、NSUserDefaults、Keychain |
| [Day32_33_Database](Day32_33_Database/) | 32-33 | FMDB 增删改查、事务、FMDatabaseQueue |
| [Day34_DatabaseDesign](Day34_DatabaseDesign/) | 34 | 笔记表设计、索引、简单迁移 |
| [Day35_HTTP](Day35_HTTP/) | 35 | NSURLSession GET/POST、状态码与 Body |
| [Day36_AFNetworking](Day36_AFNetworking/) | 36 | AFNetworking 封装、GET/POST 示例 |
| [Day37_38_NetworkData](Day37_38_NetworkData/) | 37-38 | 断点续传、上传、下载、JSON 解析 |
| [Day39_NetworkArch](Day39_NetworkArch/) | 39 | 网络层架构、APIConfig、NetworkManager、调用示例 |

## 使用说明

1. **依赖**：工程已通过 CocoaPods 引入 FMDB、AFNetworking（见项目根目录 Podfile）。Day30-31、Day35、Day37-38 部分示例仅用系统框架即可。
2. **集成**：将需要运行的示例所在目录下的 `.h` / `.m` 文件加入 Xcode 的 NetWork target；若未加入，仅作阅读与复制使用。
3. **运行**：在 `ViewController` 或 AppDelegate 中 `#import` 对应头文件并调用示例方法（各子目录 README 有调用示例）。
4. **学习文档**：对应 Markdown 文档位于 `docs/Phase3/`，建议先读文档再查看或运行示例。

## 考核对应

第3阶段考核（Day 40）不单独提供示例，可参考本文档与 `docs/Phase3/Day40-第3阶段考核.md` 中的考点与自测要点，结合上述各目录示例进行复习。
