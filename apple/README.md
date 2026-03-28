# Apple Client Skeleton

这里放的是 iAirTicket 的 Apple 端源码与可直接打开的 Xcode 工程。

## 目录说明

- `Shared/`：iPhone / Watch / Mac 共享的数据模型、ViewModel、设计系统和基础视图
- `iPhone/`：iOS 主入口与主流程页面
- `Watch/`：watchOS 轻量提醒视图
- `Mac/`：macOS 菜单栏入口与状态面板

## 直接打开

优先打开下面任一文件：

- [apple/iAirTicket.xcworkspace](/Users/heyangyangyangyang/Desktop/Code/IAirTicket/apple/iAirTicket.xcworkspace)
- [apple/iAirTicket.xcodeproj](/Users/heyangyangyangyang/Desktop/Code/IAirTicket/apple/iAirTicket.xcodeproj)

工程里已经包含 3 个 target：

1. `iAirTicketiPhone`
2. `iAirTicketWatch`
3. `iAirTicketMac`

并且已经生成了对应的 shared scheme。

## 工程生成方式

工程不是手工维护 `project.pbxproj`，而是通过脚本生成：

```bash
ruby scripts/generate_xcode_project.rb
```

适合下面这些情况：

- 新增 Swift 文件后想同步到 Xcode 工程
- 调整 target membership
- 重新生成 shared scheme

## 当前 target 归属

- `iAirTicketiPhone`：`apple/Shared` 的完整主流程共享层 + `apple/iPhone`
- `iAirTicketWatch`：最小共享模型与 mock 数据 + `apple/Watch`
- `iAirTicketMac`：菜单栏展示所需共享模型/主题/数据 + `apple/Mac`

## 当前假设

`iAirTicketWatch` 目前按独立 `watchOS App` target 初始化，方便先把页面、共享模型和同步逻辑骨架跑起来。

如果你下一步想把它改成“挂在 iPhone App 下的 Watch Container + Watch Extension”结构，我可以继续帮你调整工程。

## 当前状态

- 已提供共享模型与 mock 数据
- 已提供 iPhone 首页、订阅列表、价格趋势和同步状态视图
- 已提供 Watch 概览页
- 已提供 Mac 菜单栏面板内容
- 已提供 `Info.plist`、shared schemes 和基础资源目录

后续建议优先把 `APIClient` 接到真实后端接口，并将登录态和本地缓存接到 `AppStorage / Keychain / Core Data`。
