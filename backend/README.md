# Backend Bootstrap

这是 iAirTicket MVP 的后端初始化骨架，当前重点是先把接口边界、领域模型和目录结构固定下来。

## 当前能力

- `POST /api/auth/login`
- `GET /api/users/me`
- `POST /api/subscriptions`
- `GET /api/subscriptions`
- `PATCH /api/subscriptions/{id}`
- `DELETE /api/subscriptions/{id}`
- `GET /api/flights/search`
- `GET /api/subscriptions/{id}/snapshots`
- `GET /api/subscriptions/{id}/trend`
- `POST /api/alerts/test`
- `GET /api/alerts/logs`

## 当前实现方式

当前 `service` 层使用 mock 数据，目的是让客户端先能联调和推进页面开发。

后续可以按下面顺序替换：

1. 先把 `SubscriptionService` 接到 JPA Repository
2. 再把 `FlightService` 接真实航班数据源
3. 最后把 `AlertService` 接 Redis 去重和 APNS 推送链路

## 本地准备

需要：

- JDK 17+
- PostgreSQL
- Redis

如果你只想先联调前端，也可以先不接数据库，直接保持当前 mock service 运行。
