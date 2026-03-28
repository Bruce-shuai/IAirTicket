import Foundation

enum DeviceKind: String, CaseIterable, Identifiable, Codable {
    case iPhone = "iPhone"
    case appleWatch = "Apple Watch"
    case macBook = "MacBook"

    var id: String { rawValue }
}

enum CabinPreference: String, Codable, CaseIterable, Identifiable {
    case economy = "经济舱"
    case premiumEconomy = "超级经济舱"
    case business = "商务舱"

    var id: String { rawValue }
}

enum SyncHealth: String, Codable {
    case synced = "已同步"
    case syncing = "同步中"
    case delayed = "延迟"
}

struct FlightOption: Identifiable, Codable {
    let id: UUID
    let flightNo: String
    let departureTime: String
    let arrivalTime: String
    let price: Decimal
    let badge: String
    let isDirect: Bool

    init(id: UUID = UUID(), flightNo: String, departureTime: String, arrivalTime: String, price: Decimal, badge: String, isDirect: Bool) {
        self.id = id
        self.flightNo = flightNo
        self.departureTime = departureTime
        self.arrivalTime = arrivalTime
        self.price = price
        self.badge = badge
        self.isDirect = isDirect
    }
}

struct PricePoint: Identifiable, Codable {
    let id: UUID
    let label: String
    let price: Decimal

    init(id: UUID = UUID(), label: String, price: Decimal) {
        self.id = id
        self.label = label
        self.price = price
    }
}

struct SyncDeviceStatus: Identifiable, Codable {
    let id: UUID
    let device: DeviceKind
    let health: SyncHealth
    let detail: String

    init(id: UUID = UUID(), device: DeviceKind, health: SyncHealth, detail: String) {
        self.id = id
        self.device = device
        self.health = health
        self.detail = detail
    }
}

struct RouteSubscription: Identifiable, Codable {
    let id: UUID
    let routeTitle: String
    let departureCity: String
    let arrivalCity: String
    let departureDateText: String
    let cabinPreference: CabinPreference
    let targetPrice: Decimal
    let latestPrice: Decimal
    let lowestPrice: Decimal
    let averagePrice: Decimal
    let recommendation: String
    let trendPoints: [PricePoint]
    let flightOptions: [FlightOption]
    let syncStatuses: [SyncDeviceStatus]

    init(
        id: UUID = UUID(),
        routeTitle: String,
        departureCity: String,
        arrivalCity: String,
        departureDateText: String,
        cabinPreference: CabinPreference,
        targetPrice: Decimal,
        latestPrice: Decimal,
        lowestPrice: Decimal,
        averagePrice: Decimal,
        recommendation: String,
        trendPoints: [PricePoint],
        flightOptions: [FlightOption],
        syncStatuses: [SyncDeviceStatus]
    ) {
        self.id = id
        self.routeTitle = routeTitle
        self.departureCity = departureCity
        self.arrivalCity = arrivalCity
        self.departureDateText = departureDateText
        self.cabinPreference = cabinPreference
        self.targetPrice = targetPrice
        self.latestPrice = latestPrice
        self.lowestPrice = lowestPrice
        self.averagePrice = averagePrice
        self.recommendation = recommendation
        self.trendPoints = trendPoints
        self.flightOptions = flightOptions
        self.syncStatuses = syncStatuses
    }
}
