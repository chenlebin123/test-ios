import SwiftUI

enum MainTab: String {
    case home
    case campus
    case coins
    case message
    case mine
}

enum AppRoute: Hashable {
    case sportsHub
    case sunshineRun
    case studentCard
}

final class NavigationState: ObservableObject {
    @Published var selectedTab: MainTab = .home
    @Published var path: [AppRoute] = []
    @Published var showMenu: Bool = false

    func openSportsHub() {
        path.append(.sportsHub)
    }

    func openSunshineRun() {
        path.append(.sunshineRun)
    }

    func openStudentCard() {
        path.append(.studentCard)
    }

    func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
}
