import SwiftUI

@main
struct SonyBatteryPopupApp: App {
    @StateObject private var audioRoute = AudioRouteMonitor()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(audioRoute)
                .preferredColorScheme(.dark)
        }
    }
}
