import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var navState: NavigationState
    @State private var selectedSubTab: String = "作品"
    private let subTabs = ["作品", "收藏", "喜欢", "频道", "话题", "帖子"]

    var body: some View {
        ZStack(alignment: .top) {
            Color.white.ignoresSafeArea()

            // Top vibrant red banner
            Color(red: 0.95, green: 0.05, blue: 0.08)
                .frame(height: 300)
                .ignoresSafeArea(edges: .top)

            VStack(spacing: 0) {
                // Top action buttons (menu & star wand)
                HStack {
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.22)) {
                            navState.showMenu = true
                        }
                    }) {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 34, height: 34)
                            .overlay(
                                Image(systemName: "line.3.horizontal")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(white: 0.15))
                            )
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Circle()
                        .fill(Color.white)
                        .frame(width: 34, height: 34)
                        .overlay(
                            Image(systemName: "wand.and.stars")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(Color(white: 0.15))
                        )
                }
                .padding(.horizontal, 16)
                .padding(.top, 10)

                Spacer().frame(height: 150)

                // White rounded profile sheet
                VStack(alignment: .leading, spacing: 16) {
                    // User row
                    HStack(spacing: 12) {
                        Image("user_avatar")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 58, height: 58)
                            .clipShape(Circle())

                        HStack(spacing: 6) {
                            Text("U_387665")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Color(white: 0.1))
                            Image(systemName: "pencil")
                                .font(.system(size: 13))
                                .foregroundColor(Color(white: 0.55))
                        }

                        Spacer()

                        VStack(alignment: .trailing, spacing: 4) {
                            Image(systemName: "qrcode")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(Color(white: 0.18))
                            Text("ID：7513164")
                                .font(.system(size: 11.5))
                                .foregroundColor(Color(white: 0.45))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [Color(red: 0.96, green: 0.98, blue: 1.0), Color(red: 0.89, green: 0.97, blue: 0.99)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                    }

                    // Stats row
                    HStack(spacing: 20) {
                        statItem(count: "0", label: "关注")
                        statItem(count: "0", label: "获赞")
                        statItem(count: "0", label: "粉丝")
                    }

                    // VIP Banner
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Text("黑金护照 (免广告)")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundColor(.white)
                                HStack(spacing: 2) {
                                    Image(systemName: "diamond.fill")
                                        .font(.system(size: 9))
                                    Text("VIP")
                                        .font(.system(size: 10, weight: .heavy))
                                }
                                .foregroundColor(Color(red: 0.35, green: 0.22, blue: 0.02))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(
                                    Capsule().fill(
                                        LinearGradient(
                                            colors: [Color(red: 1.0, green: 0.88, blue: 0.45), Color(red: 0.96, green: 0.72, blue: 0.16)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                )
                            }
                            Text("办理黑金护照解锁3大权益")
                                .font(.system(size: 12))
                                .foregroundColor(Color(white: 0.62))
                        }

                        Spacer()

                        Text("立即订阅")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(Color(red: 0.04, green: 0.74, blue: 1.0)))
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color(red: 0.12, green: 0.15, blue: 0.16))
                    )

                    // 3 Quick Cards
                    HStack(spacing: 10) {
                        quickTile(icon: "doc.text.fill", title: "我的订单")
                        quickTile(icon: "gift.fill", title: "中奖记录")
                        quickTile(icon: "bag.fill", title: "电商带货")
                    }

                    // Horizontal sub-tabs
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) {
                            ForEach(subTabs, id: \.self) { tab in
                                let isActive = selectedSubTab == tab
                                HStack(spacing: 3) {
                                    if isActive {
                                        Image(systemName: "sparkle")
                                            .font(.system(size: 10, weight: .bold))
                                    }
                                    Text(tab)
                                        .font(.system(size: 13.5, weight: isActive ? .semibold : .regular))
                                }
                                .foregroundColor(isActive ? .white : Color(white: 0.3))
                                .padding(.horizontal, isActive ? 12 : 4)
                                .padding(.vertical, 5)
                                .background(
                                    Group {
                                        if isActive {
                                            Capsule().fill(Color(red: 0.04, green: 0.74, blue: 1.0))
                                        }
                                    }
                                )
                            }
                        }
                    }

                    Spacer()

                    // Empty mascot state
                    HStack {
                        Spacer()
                        Image("empty_mascot")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 110)
                        Spacer()
                    }
                    .padding(.bottom, 76)
                }
                .padding(.horizontal, 16)
                .padding(.top, 18)
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color.white)
                )
            }
        }
    }

    private func statItem(count: String, label: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 4) {
            Text(count)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(white: 0.1))
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(Color(white: 0.5))
        }
    }

    private func quickTile(icon: String, title: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(Color(red: 0.06, green: 0.70, blue: 0.94))
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(Color(white: 0.18))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 13)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(red: 0.96, green: 0.97, blue: 0.98))
        )
    }
}
