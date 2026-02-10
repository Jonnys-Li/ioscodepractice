# Day35 HTTP/HTTPS 协议基础示例

## 说明

- **NSURLSessionDemo**：使用 NSURLSession 发 GET/POST，读取状态码、Header、Body；示例使用 https（httpbin.org），系统默认做证书校验。

## 依赖

- 仅系统框架 Foundation。

## 使用方式

1. 将 `NSURLSessionDemo.h/.m` 加入 target。
2. 调用 `[NSURLSessionDemo runGetDemo]` 或 `runPostDemo` 观察控制台；或自行调用 `getWithURL:completion:` / `postWithURL:body:contentType:completion:`。

## ATS 说明

- 默认只允许 HTTPS；若需临时允许某 HTTP 域名，可在 Info.plist 配置 NSAppTransportSecurity 例外（生产环境慎用）。
