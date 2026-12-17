import SwiftUI

struct ContentView: View {
    @EnvironmentObject var navState: NavigationState

    var body: some View {
        NavigationStack(path: $navState.path) {
            ZStack(alignment: .bottom) {
                Group {
                    switch navState.selectedTab {
                    case .home:
                        HomeView()
                    case .mine:
                        ProfileView()
                    default:
                        HomeView()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if !navState.showMenu {
                    CustomTabBar()
                }

                if navState.showMenu {
                    MenuView()
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                        .zIndex(10)
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .sportsHub:
                    SportsHubView()
                case .sunshineRun:
                    SunshineRunView()
                case .studentCard:
                    StudentCardView()
                }
            }
        }
    }
}
