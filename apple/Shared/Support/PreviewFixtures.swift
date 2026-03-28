import Foundation

enum PreviewFixtures {
    static let subscriptions: [RouteSubscription] = [
        RouteSubscription(
            routeTitle: "上海 -> 东京",
            departureCity: "上海浦东 PVG",
            arrivalCity: "东京羽田 HND",
            departureDateText: "4月2日出发",
            cabinPreference: .economy,
            targetPrice: 1200,
            latestPrice: 1156,
            lowestPrice: 1128,
            averagePrice: 1356,
            recommendation: "今晚 22:00 前下单更稳",
            trendPoints: [
                PricePoint(label: "48h", price: 1398),
                PricePoint(label: "36h", price: 1286),
                PricePoint(label: "24h", price: 1204),
                PricePoint(label: "12h", price: 1128),
                PricePoint(label: "Now", price: 1156)
            ],
            flightOptions: [
                FlightOption(flightNo: "MU 523", departureTime: "08:35", arrivalTime: "12:20", price: 1156, badge: "直飞 4h45m", isDirect: true),
                FlightOption(flightNo: "JL 876", departureTime: "13:10", arrivalTime: "16:45", price: 1243, badge: "可改签", isDirect: true),
                FlightOption(flightNo: "NH 920", departureTime: "19:05", arrivalTime: "22:55", price: 1318, badge: "晚班机", isDirect: true)
            ],
            syncStatuses: [
                SyncDeviceStatus(device: .appleWatch, health: .synced, detail: "低价提醒已同步"),
                SyncDeviceStatus(device: .macBook, health: .synced, detail: "菜单栏价格卡片已同步")
            ]
        ),
        RouteSubscription(
            routeTitle: "北京 -> 新加坡",
            departureCity: "北京首都 PEK",
            arrivalCity: "新加坡樟宜 SIN",
            departureDateText: "4月18日出发",
            cabinPreference: .economy,
            targetPrice: 1850,
            latestPrice: 1999,
            lowestPrice: 1788,
            averagePrice: 2086,
            recommendation: "暂未触发目标价，建议继续观察",
            trendPoints: [
                PricePoint(label: "D-5", price: 2199),
                PricePoint(label: "D-4", price: 2080),
                PricePoint(label: "D-3", price: 2010),
                PricePoint(label: "D-2", price: 1788),
                PricePoint(label: "D-1", price: 1999)
            ],
            flightOptions: [
                FlightOption(flightNo: "SQ 801", departureTime: "09:30", arrivalTime: "15:55", price: 1999, badge: "新航直飞", isDirect: true),
                FlightOption(flightNo: "CA 975", departureTime: "14:10", arrivalTime: "20:45", price: 2140, badge: "含托运", isDirect: true)
            ],
            syncStatuses: [
                SyncDeviceStatus(device: .appleWatch, health: .syncing, detail: "最近一次同步于 1 分钟前"),
                SyncDeviceStatus(device: .macBook, health: .synced, detail: "桌面面板状态正常")
            ]
        )
    ]
}
