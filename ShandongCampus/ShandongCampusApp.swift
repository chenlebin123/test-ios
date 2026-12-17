import SwiftUI

@main
struct ShandongCampusApp: App {
    @StateObject private var navState = NavigationState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(navState)
                .preferredColorScheme(.light)
        }
    }
}
