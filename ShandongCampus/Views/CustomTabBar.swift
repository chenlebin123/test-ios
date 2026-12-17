import SwiftUI

struct CustomTabBar: View {
    @EnvironmentObject var navState: NavigationState

    var body: some View {
        HStack(spacing: 0) {
            tabItem(tab: .home, title: "首页", icon: "bolt.shield.fill", inactiveIcon: "house") {
                navState.selectedTab = .home
            }
            tabItem(tab: .campus, title: "本校", icon: "graduationcap.fill", inactiveIcon: "graduationcap") {
                // Static per requirement
            }
            tabItem(tab: .coins, title: "闪金币", icon: "bolt.circle.fill", inactiveIcon: "bolt.circle") {
                // Static per requirement
            }
            tabItem(tab: .message, title: "闪信", icon: "ellipsis.bubble.fill", inactiveIcon: "ellipsis.bubble") {
                // Static per requirement
            }
            tabItem(tab: .mine, title: "我的", icon: "bolt.shield.fill", inactiveIcon: "person.crop.circle") {
                navState.selectedTab = .mine
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(.ultraThinMaterial)
                .background(Capsule().fill(Color.white.opacity(0.88)))
                .shadow(color: Color.black.opacity(0.08), radius: 14, x: 0, y: 4)
        )
        .padding(.horizontal, 16)
        .padding(.bottom, 6)
    }

    @ViewBuilder
    private func tabItem(
        tab: MainTab,
        title: String,
        icon: String,
        inactiveIcon: String,
        action: @escaping () -> Void
    ) -> some View {
        let isSelected = navState.selectedTab == tab
        Button(action: action) {
            VStack(spacing: 2) {
                if isSelected && (tab == .home || tab == .mine) {
                    MascotTabIcon()
                        .frame(width: 24, height: 22)
                } else {
                    Image(systemName: isSelected ? icon : inactiveIcon)
                        .font(.system(size: 19, weight: .medium))
                        .foregroundColor(isSelected ? Color(red: 0.08, green: 0.72, blue: 1.0) : Color(white: 0.56))
                        .frame(height: 22)
                }
                Text(title)
                    .font(.system(size: 10.5, weight: isSelected ? .semibold : .regular))
                    .foregroundColor(isSelected ? Color(white: 0.12) : Color(white: 0.45))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 5)
            .background(
                Group {
                    if isSelected {
                        Capsule()
                            .fill(Color(red: 0.93, green: 0.95, blue: 0.97))
                    }
                }
            )
        }
        .buttonStyle(.plain)
    }
}

struct MascotTabIcon: View {
    var body: some View {
        ZStack {
            // Cute cyan rounded mascot head with ears
            HStack(spacing: 8) {
                Circle().fill(Color(red: 0.06, green: 0.76, blue: 1.0)).frame(width: 8, height: 8)
                Circle().fill(Color(red: 0.06, green: 0.76, blue: 1.0)).frame(width: 8, height: 8)
            }
            .offset(y: -7)

            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(red: 0.06, green: 0.76, blue: 1.0))
                .frame(width: 22, height: 18)
                .offset(y: 1)

            Image(systemName: "bolt.fill")
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(Color(red: 1.0, green: 0.56, blue: 0.05))
                .offset(y: -3)

            HStack(spacing: 4) {
                Capsule().fill(Color.white).frame(width: 2, height: 4)
                Capsule().fill(Color.white).frame(width: 2, height: 4)
            }
            .offset(y: 4)
        }
    }
}
