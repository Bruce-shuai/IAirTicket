# iAirTicket

iAirTicket 是一个围绕机票搜索、低价监控、价格提醒与多端同步的 MVP 项目仓库。

当前仓库已经初始化为一个可继续开发的 monorepo 骨架，包含：

- `backend/`：Spring Boot 风格后端骨架，覆盖认证、用户、订阅、航班、价格趋势、提醒等接口入口
- `apple/`：iPhone / Apple Watch / Mac 的 SwiftUI 源码骨架，以及共享模型与视图模型
- `docs/prototypes/`：原有静态原型、设计交接稿与技术方案归档
- `scripts/`：后续本地开发脚本预留目录

## 仓库结构

```text
iAirTicket
├── apple
│   ├── Shared
│   ├── iPhone
│   ├── Watch
│   └── Mac
├── backend
│   ├── src/main/java/com/iairticket/backend
│   └── src/main/resources
├── docs/prototypes
└── scripts
```

## 已初始化内容

### 后端

- Spring Boot 3 风格工程结构
- 用户、设备、订阅、价格快照、提醒日志的领域模型
- `Auth / User / Subscription / Flight / Alert` 五组 REST Controller
- 面向 MVP 的 mock service，方便前端先并行联调
- `PostgreSQL + Redis` 本地依赖示例

### Apple 端

- iPhone 主流程的 SwiftUI 页面骨架
- Watch 轻量同步视图
- Mac 菜单栏面板视图
- 共享数据模型、设计系统常量、Mock 数据与 ViewModel

## 本地开发建议

### 1. 启动基础依赖

```bash
docker compose up -d
```

### 2. 后端

当前环境缺少 `Java Runtime`，所以我还没法在本机把后端真正跑起来；不过仓库里已经具备 `Gradle Wrapper`，你装好 JDK 17+ 后就能直接启动。

建议本地准备：

- JDK 17+

启动命令示例：

```bash
cd backend
./gradlew bootRun
```

### 3. Apple 端

当前先提供源码骨架，便于你后续在 Xcode 中建立：

- iOS App Target
- watchOS App Target
- macOS App Target

然后把 `apple/Shared` 加到三个 target，共享模型和视图逻辑即可。

## 接下来推荐优先做的事

1. 确认航班数据源接入策略，决定 `FlightService` 的真实实现方向
2. 补 JWT 鉴权与设备绑定流程
3. 把 Apple 端源码接入正式 Xcode 工程
4. 让订阅、价格快照、提醒日志从 mock service 切到数据库

## 原型与方案

原有静态稿和方案文档已归档到 [docs/prototypes](/Users/heyangyangyangyang/Desktop/Code/IAirTicket/docs/prototypes)。
