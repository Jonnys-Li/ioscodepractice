# iOS 学习与项目代码仓库

本仓库为 iOS（Objective-C）学习过程中的**日常练习**与**自制项目**合集，适合用作学习参考或简历展示。

---

## 一、仓库结构概览

```
code/
├── 日常练习/           # 按学习阶段划分的练习项目
└── 自制项目/
    ├── 学习文档+对应项目演示/   # 带文档的示例工程
    └── 综合小项目/             # 完整小应用
```

---

## 二、日常练习（按天数/阶段）

按学习天数组织，每个子目录多为独立 Xcode 工程，可直接打开运行。

### 2.1 DAY_1-5_UIView详解

| 目录 | 说明 |
|------|------|
| **UIview** | UIView 基础：视图创建、层级、基本属性 |
| **UIView_func** | UIView 常用方法练习 |
| **UIView_location** | 视图位置、frame、bounds、center 等布局相关 |

### 2.2 DAY_6-10_UI控件

| 目录 | 说明 |
|------|------|
| **UIImage** | 图片加载、展示、Assets 使用 |
| **UILabel** | 文本标签、富文本、多行与属性设置 |

### 2.3 DAY_11-24_TableView与CollectionView

**TableView 相关：**

| 目录 | 说明 |
|------|------|
| **CellFreeStyle** | 多种 Cell 样式、AFNetworking/MJExtension/MJRefresh 等综合使用 |
| **LBWTableView** | TableView 基础用法与 Masonry 布局 |
| **TableViewAllUNeed** | TableView 常用功能汇总示例 |
| **UItableViewCellIDetail** | Cell 复用、自定义 Cell、详情展示 |

**CollectionView 相关：**

| 目录 | 说明 |
|------|------|
| **FlowLayOut** | UICollectionViewFlowLayout 流式布局 |
| **masonry** | CollectionView + Masonry 布局练习 |
| **UIcollectionViewLayout** | 自定义 Layout 入门 |
| **多Cell实现（瀑布流）** | 瀑布流、多类型 Cell（mutiTypeCell 工程） |

### 2.4 DAY_25-30_动画

| 目录 | 说明 |
|------|------|
| **Animation** | 通用动画示例（含 Masonry、SDWebImage、瀑布流等） |
| **BezeiPath** | 贝塞尔曲线（如 GooeyBadgeView 粘性效果） |
| **BuildACock** | 自定义时钟视图（ClockView） |
| **CoreAnimation** | Core Animation 基础 |
| **OffscreenRendering** | 离屏渲染相关示例 |
| **shackImg** | 图片抖动等动效 |

### 2.5 DAY_31-35_手势交互

| 目录 | 说明 |
|------|------|
| **HitTest** | 事件传递、HitTest、自定义 LBWButton 响应区域 |
| **第二次考核项目-进度条** | 进度条相关考核 demo |

### 2.6 DAY_36-40_网络与数据

| 目录 | 说明 |
|------|------|
| **NetworkManager** | 网络请求封装、数据缓存（NetWorkManager、DataCacheManager、NSString+Cache） |

---

## 三、自制项目

### 3.1 学习文档+对应项目演示

与阶段学习文档配套的示例工程，便于「文档 + 代码」一起看。

#### NetWork

- **用途**：第 3 阶段「数据持久化与网络编程」的配套示例。
- **结构**：
  - `NetWork/Examples/`：按天数划分的示例代码（见下表）。
  - `docs/Phase3/` 或 `NetWork/docs/Phase3/`：对应 Markdown 学习文档（本地存储、数据库、HTTP、AFNetworking、网络层架构等）。
- **依赖**：CocoaPods（FMDB、AFNetworking 等），使用前请 `pod install`。
- **示例目录与内容**：

| 子目录 | 对应天数 | 内容概要 |
|--------|----------|----------|
| Day30_31_LocalStorage | 30-31 | 沙盒、NSUserDefaults、Keychain（KeychainHelper、SandboxHelper、UserDefaultsDemo） |
| Day32_33_Database | 32-33 | FMDB 增删改查、事务、FMDatabaseQueue |
| Day34_DatabaseDesign | 34 | 笔记表设计、索引、NoteTableManager |
| Day35_HTTP | 35 | NSURLSession GET/POST、状态码与 Body |
| Day36_AFNetworking | 36 | AFNetworking 封装、AFNetworkingManager |
| Day37_38_NetworkData | 37-38 | 断点续传、上传下载、JSON 解析（FileDownloadHelper、FileUploadHelper、ResumableDownloadHelper 等） |
| Day39_NetworkArch | 39 | 网络层架构：APIConfig、NetworkManager、调用示例 |

详细说明见：`自制项目/学习文档+对应项目演示/NetWork/NetWork/Examples/README.md`。

#### UIDemo

- **用途**：UI 与交互的综合性 Demo，配合学习文档做界面与生命周期、布局、列表等演示。
- **结构**（均在 `UIDemo/UIDemo/` 下）：
  - **Main**：AppDelegate、SceneDelegate、主 ViewController。
  - **LifeCycle**：视图/控制器生命周期演示（LifecycleDemoController）。
  - **FrameAndLayout**：布局示例（LayoutDemoViewController）。
  - **UITableView**：TableView 使用、CustomTableViewCell、DataModel。
  - **UICollectionView**：CollectionView 使用、CustomCollectionViewCell。
  - **MutitypeCell**：多类型 Cell（MultiTypeCellViewController）。
  - **CoreAnimation**：动画示例（AnimationDemoViewController）。
  - **ResponderChain**：响应链、手势（GestureDemoViewController、CustomHitTestView）。
  - **UIViewAndCALayer**：视图与 CALayer 渲染（RenderDemoViewController）。
  - **PreLoadingImage**：图片预加载（ImagePreloadViewController）。
  - **Utils**：如高度缓存（HeightCache）。
- **依赖**：CocoaPods（Masonry、SDWebImage、CHTCollectionViewWaterfallLayout 等），需 `pod install`。

### 3.2 综合小项目

完整可运行的小应用，涉及列表、网络、本地存储、UI 等综合运用。

| 项目目录 | 说明 |
|----------|------|
| **今日头条** | 新闻类列表、网络请求、MJRefresh/YYModel 等，含 Manager 与 SupportingFiles 说明（见项目内 ReadMe.md） |
| **今日膳食** | 与饮食/膳食相关的小应用，CollectionView + Masonry 等 |
| **彩票** | 彩票相关 UI 与逻辑，YYModel、MJRefresh、AFNetworking |
| **百思不得姐** | 高仿「百思不得姐」风格的列表与交互 |
| **记录卡片** | 卡片式记录应用，使用 FMDB、LKDBHelper、Masonry 等做本地存储与布局 |
| **通讯录** | 通讯录列表与菜单（ContactMenu），Masonry、瀑布流布局 |
| **高仿朋友圈** | 朋友圈风格列表与图文展示（TableViewPure） |

各项目多为独立 Xcode 工程，多数通过 CocoaPods 管理依赖，打开前请先在该项目目录下执行 `pod install`，再使用 `.xcworkspace` 打开。

---

## 四、技术栈与依赖（常见）

- **语言**：Objective-C  
- **UI 布局**：Masonry、Auto Layout、部分 Storyboard  
- **网络**：NSURLSession、AFNetworking  
- **数据解析**：MJExtension、YYModel  
- **图片**：SDWebImage  
- **列表**：UITableView、UICollectionView，瀑布流：CHTCollectionViewWaterfallLayout  
- **下拉刷新**：MJRefresh  
- **本地存储**：NSUserDefaults、Keychain、FMDB、LKDBHelper  

---

## 五、使用说明

1. **运行前**：若项目根目录有 `Podfile`，请先执行 `pod install`，再用 `.xcworkspace` 打开。  
2. **日常练习**：每个子目录多为独立工程，可直接打开对应 `.xcodeproj` 或 `.xcworkspace` 运行。  
3. **NetWork 示例**：示例代码在 `NetWork/Examples/` 各子目录下，需将用到的 `.h`/`.m` 加入 NetWork target，或在 ViewController/AppDelegate 中按各示例 README 调用。  
4. **文档**：NetWork 的 Phase3 文档在 `NetWork/docs/Phase3/` 或 `NetWork/NetWork/docs/Phase3/`，建议先读文档再对照示例代码。

---

## 六、目录与文件说明汇总表

| 路径 | 类型 | 说明 |
|------|------|------|
| `日常练习/DAY_1-5_UIView详解/` | 目录 | UIView 基础与位置布局练习 |
| `日常练习/DAY_6-10_UI控件/` | 目录 | UIImage、UILabel 等基础控件 |
| `日常练习/DAY_11-24_TableView与CollectionView/` | 目录 | TableView、CollectionView、瀑布流、多 Cell |
| `日常练习/DAY_25-30_动画/` | 目录 | 动画、贝塞尔、Core Animation、离屏渲染等 |
| `日常练习/DAY_31-35_手势交互/` | 目录 | HitTest、进度条考核项目 |
| `日常练习/DAY_36-40_网络与数据/` | 目录 | 网络封装与数据缓存示例 |
| `自制项目/学习文档+对应项目演示/NetWork/` | 目录 | 网络与数据持久化阶段示例 + Phase3 文档 |
| `自制项目/学习文档+对应项目演示/UIDemo/` | 目录 | UI/生命周期/列表/动画/响应链等综合 Demo |
| `自制项目/综合小项目/今日头条/` | 目录 | 新闻类综合小应用 |
| `自制项目/综合小项目/今日膳食/` | 目录 | 膳食相关小应用 |
| `自制项目/综合小项目/彩票/` | 目录 | 彩票相关小应用 |
| `自制项目/综合小项目/百思不得姐/` | 目录 | 高仿百思不得姐风格应用 |
| `自制项目/综合小项目/记录卡片/` | 目录 | 卡片记录 + 本地数据库 |
| `自制项目/综合小项目/通讯录/` | 目录 | 通讯录与菜单 |
| `自制项目/综合小项目/高仿朋友圈/` | 目录 | 朋友圈风格列表应用 |

---
<<<<<<< HEAD

如要针对**单个文件**的说明（例如某个 `.h`/`.m` 的职责），可进入对应工程或查看各子目录内的 README/项目说明文档。
=======
>>>>>>> 9a24395d4c2d5af42775566cfc53ec2bf7915867
