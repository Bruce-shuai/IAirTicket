# iAirTicket 技术方案

## 1. 项目概述

### 1.1 项目定位

iAirTicket 是一个围绕机票搜索、低价监控、价格提醒与多端同步的出行产品。  
MVP 阶段重点验证以下核心价值：

- 用户是否愿意持续关注航线价格
- 用户是否愿意设置提醒并接收通知
- 多端同步是否能提升查看效率

### 1.2 MVP 目标

MVP 不追求完整购票闭环，优先实现：

- 航班搜索与基础筛选
- 历史价格展示与低价判断
- 价格提醒
- iPhone 主功能体验
- Apple Watch / MacBook 信息透传

## 2. 产品范围

### 2.1 设备策略

#### iPhone

作为主设备，承担完整业务能力：

- 搜索出发地、目的地、出行日期
- 查看推荐航班
- 查看价格趋势
- 开启低价提醒
- 查看优惠券与辅助抢票状态

#### Apple Watch

作为提醒终端，仅展示核心信息：

- 当前监控航线
- 当前最低价
- 提醒是否触发
- 与 iPhone 的同步状态

#### MacBook

作为桌面信息透传终端，仅展示菜单栏状态：

- 菜单栏 logo
- 当前航线
- 当前价格
- 同步状态
- 点击 logo 后展示基础信息面板

### 2.2 MVP 功能清单

- 用户登录与设备绑定
- 航线订阅
- 航班数据获取
- 价格快照存储
- 低价提醒规则
- APNS / 本地通知下发
- 多端同步

### 2.3 暂不纳入 MVP 的功能

- 自动抢票
- 优惠券自动领取
- 复杂机器学习预测
- GraphQL
- Android 端

## 3. 技术架构

## 3.1 总体架构

系统分为 4 个模块：

1. 客户端
2. 业务服务
3. 价格采集与分析服务
4. 通知服务

### 3.2 架构分层

#### 客户端层

- iPhone: `Swift + SwiftUI`
- Apple Watch: `SwiftUI + WatchKit`
- MacBook: `SwiftUI Menu Bar Extra` 或 `macOS App + MenuBar`

#### 接口层

- `Spring Boot REST API`
- 鉴权、用户、订阅、航班、价格、通知统一由后端提供

#### 业务层

- 用户管理
- 航线订阅管理
- 价格快照管理
- 提醒规则管理
- 设备同步状态管理

#### 数据层

- `PostgreSQL`：核心业务数据
- `Redis`：热点缓存与提醒任务辅助

## 4. 客户端方案

### 4.1 iPhone

#### 技术栈

- `Swift`
- `SwiftUI`
- `UserNotifications`
- `Core Data`

#### 页面结构

- 首页
- 搜索结果页
- 航班详情页
- 提醒设置页
- 我的订阅页

#### 本地能力

- 本地缓存最近搜索记录
- 缓存最近价格快照
- 保存提醒配置

### 4.2 Apple Watch

#### 技术栈

- `SwiftUI`
- `WatchKit`
- `WatchConnectivity`

#### 功能策略

- 不承担复杂输入
- 只接收来自 iPhone 的关键提醒数据
- 显示低价提醒、航班摘要、同步状态

### 4.3 MacBook

#### 技术栈

- `SwiftUI`
- `MenuBarExtra`
- `AppStorage` / 本地缓存

#### 功能策略

- 主入口为菜单栏
- 菜单栏始终显示 logo 与基础状态
- 点击 logo 展示轻量面板
- 不承担复杂筛选与编辑

## 5. 后端方案

### 5.1 技术栈

- `Java 17+`
- `Spring Boot`
- `Spring Security`
- `Spring Data JPA`
- `PostgreSQL`
- `Redis`

### 5.2 核心服务模块

#### 用户服务

- 注册登录
- Token 鉴权
- 用户设备绑定

#### 订阅服务

- 创建航线订阅
- 更新目标价格
- 查询当前订阅

#### 航班服务

- 查询航班列表
- 返回价格与基础信息

#### 价格服务

- 存储价格快照
- 提供历史价格查询
- 计算最低价、均价、趋势

#### 通知服务

- 判断是否触发提醒
- 推送到 iPhone
- 同步到 Watch / Mac

## 6. 数据库设计

### 6.1 核心表

#### `user`

- `id`
- `email`
- `nickname`
- `created_at`

#### `device`

- `id`
- `user_id`
- `device_type`
- `device_token`
- `last_active_at`

#### `route_subscription`

- `id`
- `user_id`
- `departure_city`
- `arrival_city`
- `departure_date`
- `cabin_type`
- `target_price`
- `status`
- `created_at`

#### `flight_snapshot`

- `id`
- `subscription_id`
- `flight_no`
- `departure_time`
- `arrival_time`
- `price`
- `currency`
- `baggage_info`
- `captured_at`

#### `price_alert_log`

- `id`
- `subscription_id`
- `trigger_price`
- `alert_type`
- `sent_to_device`
- `sent_at`

## 7. API 设计

### 7.1 用户

- `POST /api/auth/login`
- `GET /api/users/me`

### 7.2 航线订阅

- `POST /api/subscriptions`
- `GET /api/subscriptions`
- `PATCH /api/subscriptions/{id}`
- `DELETE /api/subscriptions/{id}`

### 7.3 航班与价格

- `GET /api/flights/search`
- `GET /api/subscriptions/{id}/snapshots`
- `GET /api/subscriptions/{id}/trend`

### 7.4 通知

- `POST /api/alerts/test`
- `GET /api/alerts/logs`

## 8. 提醒策略

### 8.1 MVP 规则

- 当价格低于目标价格时触发提醒
- 当价格刷新后低于最近 24 小时最低值时触发提醒
- 同一订阅在短时间内避免重复提醒

### 8.2 去重机制

- Redis 保存最近提醒记录
- 相同订阅、相同价格区间在指定时间内不重复发送

## 9. 价格分析策略

### 9.1 MVP 阶段

MVP 不使用复杂机器学习模型，采用规则分析：

- 最近价格最低值
- 最近价格均值
- 最近价格波动幅度
- 节假日前后价格区间对比

### 9.2 后续可升级方向

- 节假日价格预测模型
- 航线季节性趋势分析
- 用户个性化订阅推荐

## 10. 推送与同步

### 10.1 通知链路

1. 定时任务拉取价格
2. 后端更新价格快照
3. 命中提醒规则
4. 推送到 iPhone
5. iPhone 同步到 Watch / Mac

### 10.2 同步策略

- iPhone 作为主设备
- Watch 与 Mac 使用轻量状态同步
- 设备端只保存展示所需的最小数据

## 11. 安全与稳定性

### 11.1 安全

- 使用 `Spring Security + JWT`
- 设备 Token 单独存储
- 接口权限按用户隔离

### 11.2 稳定性

- Redis 缓存热点航线
- 价格采集失败支持重试
- 通知失败记录日志并重发

## 12. 开发阶段规划

### Phase 1：基础能力

- 用户系统
- 航班搜索接口
- 订阅创建
- 价格快照入库

### Phase 2：提醒闭环

- 价格规则判断
- iPhone 推送
- Watch / Mac 同步

### Phase 3：体验优化

- 历史趋势图
- 优惠券展示
- 菜单栏体验优化

## 13. 风险与注意事项

- 航班数据源接入方式需要尽早明确
- 提醒频率需要做好去重与限流
- Apple Watch 与 Mac 仅做透传，避免承担复杂交互
- 自动抢票与优惠券抓取涉及较高合规与平台风险，不建议放入 MVP

## 14. 结论

iAirTicket MVP 的核心不是“完整买票”，而是“发现低价并及时提醒”。  
因此技术方案应优先保证以下三点：

- iPhone 主流程顺畅
- 价格数据可持续获取
- 提醒链路稳定可靠

在此基础上，Apple Watch 与 MacBook 只承担信息透传角色，可以更快完成 MVP 验证并降低开发复杂度。
