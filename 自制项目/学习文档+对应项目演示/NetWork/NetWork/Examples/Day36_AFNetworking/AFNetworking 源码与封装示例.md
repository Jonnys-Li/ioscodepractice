# Day36 AFNetworking 源码与封装示例

## 说明

- **AFNetworkingManager**：单例、BaseURL、通用 Header、GET/POST、非 2xx 状态码统一走 failure 回调。
- **AFNetworkingManagerUsage**：调用 GET/POST 示例（使用 httpbin.org）。

## 依赖

- AFNetworking（CocoaPods：`pod 'AFNetworking'`）

## 使用方式

1. 将本目录 `.h` / `.m` 加入 target，并链接 AFNetworking。
2. 在 App 启动或需要处调用：
   - `[AFNetworkingManagerUsage runGetExample]`;
   - `[AFNetworkingManagerUsage runPostExample]`;
3. 业务中直接使用 `[AFNetworkingManager sharedManager]` 的 get/post 方法，可先设置 `baseURLString` 和 `setCommonHeaderValue:forKey:`。
