import SwiftUI

@main
struct iAirTicketMacApp: App {
    var body: some Scene {
        MenuBarExtra("iAirTicket", systemImage: "airplane.circle.fill") {
            MenuBarPanelView()
        }
    }
}
