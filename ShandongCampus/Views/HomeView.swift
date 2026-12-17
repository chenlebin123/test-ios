import SwiftUI

struct HomeView: View {
    @EnvironmentObject var navState: NavigationState
    @State private var searchText: String = ""

    var body: some View {
        ZStack(alignment: .top) {
            Color(red: 0.96, green: 0.97, blue: 0.98)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    topBannerSection
                    quickActionsCard
                        .offset(y: -16)
                    productStripSection
                        .padding(.top, -4)
                    flashCoinsCard
                        .padding(.top, 12)
                    campusNewsSection
                        .padding(.top, 16)
                    Spacer(minLength: 96)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }

    // MARK: - Top Sky Banner & Search Bar
    private var topBannerSection: some View {
        VStack(spacing: 0) {
            // Sky-blue status bar + search header
            ZStack(alignment: .bottom) {
                LinearGradient(
                    colors: [
                        Color(red: 0.25, green: 0.66, blue: 0.98),
                        Color(red: 0.42, green: 0.77, blue: 0.99)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )

                HStack(spacing: 10) {
                    Text("闪动")
                        .font(.system(size: 20, weight: .heavy))
                        .italic()
                        .foregroundColor(.white)
                        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)

                    HStack(spacing: 6) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(white: 0.35))
                        Text("输入搜索内容")
                            .font(.system(size: 14))
                            .foregroundColor(Color(white: 0.55))
                        Spacer()
                        Image(systemName: "viewfinder")
                            .font(.system(size: 15))
                            .foregroundColor(Color(white: 0.45))
                    }
                    .padding(.horizontal, 12)
                    .frame(height: 34)
                    .background(Capsule().fill(Color.white.opacity(0.92)))
                }
                .padding(.horizontal, 14)
                .padding(.bottom, 8)
                .padding(.top, 54)
            }
            .frame(height: 98)

            Image("home_banner_bg")
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 195)
                .clipped()
        }
    }

    // MARK: - 6 Quick Action Icons
    private var quickActionsCard: some View {
        HStack(spacing: 0) {
            quickActionButton(
                title: "运动",
                badge: nil,
                badgeColor: .clear,
                iconBg: Color(red: 0.88, green: 0.94, blue: 1.0),
                iconColor: Color(red: 0.16, green: 0.56, blue: 0.98),
                systemIcon: "figure.run",
                action: { navState.openSportsHub() }
            )
            quickActionButton(
                title: "吃饭",
                badge: "领红包",
                badgeColor: Color(red: 0.95, green: 0.25, blue: 0.22),
                iconBg: Color(red: 1.0, green: 0.90, blue: 0.88),
                iconColor: Color(red: 0.92, green: 0.28, blue: 0.26),
                systemIcon: "takeoutbag.and.cup.and.straw.fill",
                action: {}
            )
            quickActionButton(
                title: "活动",
                badge: "福利",
                badgeColor: Color(red: 0.95, green: 0.25, blue: 0.22),
                iconBg: Color(red: 0.86, green: 0.98, blue: 0.91),
                iconColor: Color(red: 0.12, green: 0.78, blue: 0.45),
                systemIcon: "storefront.fill",
                action: {}
            )
            quickActionButton(
                title: "跑格",
                badge: "懂你",
                badgeColor: Color(red: 0.95, green: 0.35, blue: 0.20),
                iconBg: Color(red: 0.89, green: 0.92, blue: 1.0),
                iconColor: Color(red: 0.34, green: 0.46, blue: 0.96),
                systemIcon: "person.2.fill",
                action: {}
            )
            quickActionButton(
                title: "逛逛",
                badge: nil,
                badgeColor: .clear,
                iconBg: Color(red: 1.0, green: 0.95, blue: 0.82),
                iconColor: Color(red: 0.96, green: 0.68, blue: 0.12),
                systemIcon: "crown.fill",
                action: {}
            )
            quickActionButton(
                title: "商城",
                badge: nil,
                badgeColor: .clear,
                iconBg: Color(red: 1.0, green: 0.93, blue: 0.82),
                iconColor: Color(red: 0.98, green: 0.64, blue: 0.14),
                systemIcon: "bag.fill",
                action: {}
            )
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 6)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 2)
        )
        .padding(.horizontal, 12)
    }

    private func quickActionButton(
        title: String,
        badge: String?,
        badgeColor: Color,
        iconBg: Color,
        iconColor: Color,
        systemIcon: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(spacing: 6) {
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 13, style: .continuous)
                        .fill(iconBg)
                        .frame(width: 42, height: 42)
                        .overlay(
                            Image(systemName: systemIcon)
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(iconColor)
                        )

                    if let badge {
                        Text(badge)
                            .font(.system(size: 8.5, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 4.5)
                            .padding(.vertical, 1.5)
                            .background(Capsule().fill(badgeColor))
                            .offset(x: 8, y: -4)
                    }
                }
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(white: 0.18))
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    // MARK: - Product Cards Strip
    private var productStripSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                productCard(imageName: "product_bear", discount: "可抵¥7.1", original: "¥30", price: "¥22.9")
                productCard(imageName: "product_blanket", discount: "可抵¥9", original: "¥27", price: "¥18")
                productCard(imageName: "product_hat", discount: "可抵¥5.8", original: "¥18", price: "¥12.2")
                productCard(imageName: "product_scarf", discount: "可抵¥5", original: "¥29", price: "¥24")
            }
            .padding(.horizontal, 12)
        }
    }

    private func productCard(imageName: String, discount: String, original: String, price: String) -> some View {
        VStack(spacing: 6) {
            ZStack(alignment: .bottom) {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 106, height: 102)
                    .clipped()

                HStack(spacing: 3) {
                    Circle()
                        .fill(Color(red: 1.0, green: 0.80, blue: 0.15))
                        .frame(width: 11, height: 11)
                        .overlay(
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 6.5, weight: .bold))
                                .foregroundColor(.white)
                        )
                    Text(discount)
                        .font(.system(size: 10.5, weight: .medium))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 3)
                .background(Color.black.opacity(0.45))
            }
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

            HStack(spacing: 4) {
                Text("原价")
                    .font(.system(size: 9.5, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 5)
                    .padding(.vertical, 1.5)
                    .background(Capsule().fill(Color(red: 0.12, green: 0.78, blue: 0.98)))
                Text(original)
                    .font(.system(size: 11.5))
                    .foregroundColor(Color(white: 0.45))
            }

            Text(price)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Color(red: 0.98, green: 0.40, blue: 0.15))
                .padding(.bottom, 6)
        }
        .frame(width: 106)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color.white)
        )
    }

    // MARK: - 闪金币 Card
    private var flashCoinsCard: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color(red: 1.0, green: 0.80, blue: 0.15))
                            .frame(width: 18, height: 18)
                            .overlay(
                                Image(systemName: "bolt.fill")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.white)
                            )
                        Text("闪金币")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(white: 0.15))
                    }

                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("3050")
                            .font(.system(size: 27, weight: .bold, design: .rounded))
                            .foregroundColor(Color(white: 0.1))
                        Text("≈ 1.01元")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(Color(white: 0.35))
                    }
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("0元")
                            .font(.system(size: 10.5, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 2)
                            .background(Capsule().fill(Color(red: 0.98, green: 0.48, blue: 0.14)))

                        ZStack(alignment: .trailing) {
                            Capsule()
                                .fill(Color.white)
                                .frame(width: 156, height: 14)
                                .shadow(color: .black.opacity(0.04), radius: 2, x: 0, y: 1)

                            Circle()
                                .fill(Color(red: 1.0, green: 0.84, blue: 0.88))
                                .frame(width: 24, height: 24)
                                .overlay(
                                    Image(systemName: "envelope.fill")
                                        .font(.system(size: 11))
                                        .foregroundColor(Color(red: 0.98, green: 0.38, blue: 0.48))
                                )
                        }
                    }

                    HStack(spacing: 2) {
                        Text("集满立得")
                            .foregroundColor(Color(white: 0.25))
                        Text("8元")
                            .foregroundColor(Color(red: 0.96, green: 0.25, blue: 0.25))
                            .fontWeight(.semibold)
                        Text("现金，")
                            .foregroundColor(Color(white: 0.25))
                        Text("去获取")
                            .foregroundColor(Color(red: 0.08, green: 0.70, blue: 0.98))
                            .fontWeight(.medium)
                        Image(systemName: "play.fill")
                            .font(.system(size: 7))
                            .foregroundColor(Color(red: 0.08, green: 0.70, blue: 0.98))
                    }
                    .font(.system(size: 11.5))
                }
            }

            Divider().opacity(0.5)

            HStack(spacing: 10) {
                Circle()
                    .fill(Color(red: 0.92, green: 0.96, blue: 1.0))
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: "fork.knife")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(red: 0.14, green: 0.60, blue: 0.94))
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text("点击2个商品")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(white: 0.18))
                    HStack(spacing: 4) {
                        Circle()
                            .fill(Color(red: 1.0, green: 0.80, blue: 0.15))
                            .frame(width: 12, height: 12)
                            .overlay(
                                Image(systemName: "bolt.fill")
                                    .font(.system(size: 7, weight: .bold))
                                    .foregroundColor(.white)
                            )
                        Text("闪金币+200~500")
                            .font(.system(size: 11.5))
                            .foregroundColor(Color(red: 0.92, green: 0.60, blue: 0.10))
                    }
                }

                Spacer()

                Text("去完成 (0/10)")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(
                        Capsule().fill(
                            LinearGradient(
                                colors: [Color(red: 0.34, green: 0.78, blue: 1.0), Color(red: 0.16, green: 0.54, blue: 0.98)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    )
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.88, green: 0.97, blue: 1.0), Color.white],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .padding(.horizontal, 12)
    }

    // MARK: - 校园新鲜事
    private var campusNewsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("校园新鲜事")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Color(white: 0.1))
                .padding(.horizontal, 14)

            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color(red: 0.18, green: 0.25, blue: 0.34))
                    .frame(height: 110)
                    .overlay(
                        VStack(alignment: .leading, spacing: 4) {
                            Text("盛大启幕")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.black.opacity(0.45))
                            Spacer()
                            Text("杭州星映影城IMAX激光启幕仪式")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.white.opacity(0.9))
                                .lineLimit(2)
                        }
                        .padding(10),
                        alignment: .leading
                    )

                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color(red: 1.0, green: 0.45, blue: 0.32), Color(red: 0.98, green: 0.62, blue: 0.42)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 110)

                    Circle()
                        .fill(Color.black.opacity(0.35))
                        .frame(width: 20, height: 20)
                        .overlay(
                            Image(systemName: "xmark")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                        )
                        .padding(6)
                }
            }
            .padding(.horizontal, 12)
        }
    }
}
