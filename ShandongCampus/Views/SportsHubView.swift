import SwiftUI

struct SportsHubView: View {
    @EnvironmentObject var navState: NavigationState
    @AppStorage("sc_school") private var school: String = "新疆师范大学"

    private let tools: [(icon: String, title: String)] = [
        ("tray.full.fill", "日常考勤"),
        ("desktopcomputer", "在线选课"),
        ("heart.fill", "体质测试"),
        ("square.and.pencil", "理论考试"),
        ("stopwatch.fill", "体测成绩"),
        ("flag.fill", "学校活动"),
        ("calendar.badge.clock", "场馆预约"),
        ("trophy.fill", "赛事报名"),
        ("doc.plaintext.fill", "我的申请"),
        ("crown.fill", "俱乐部"),
        ("play.tv.fill", "赛事直播"),
        ("qrcode.viewfinder", "扫一扫")
    ]

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                colors: [Color(red: 0.85, green: 0.96, blue: 1.0), Color.white],
                startPoint: .top,
                endPoint: .center
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Top bar
                HStack {
                    Button(action: { navState.pop() }) {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 34, height: 34)
                            .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                            .overlay(
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color(white: 0.15))
                            )
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Circle()
                        .fill(Color.white)
                        .frame(width: 34, height: 34)
                        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                        .overlay(
                            Image(systemName: "envelope.fill")
                                .font(.system(size: 15))
                                .foregroundColor(Color(white: 0.15))
                        )
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                // School header
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color(red: 0.06, green: 0.74, blue: 1.0))
                        .frame(width: 48, height: 48)
                        .overlay(
                            Image(systemName: "bolt.shield")
                                .font(.system(size: 22, weight: .medium))
                                .foregroundColor(.white)
                        )
                    Text(school)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(Color(white: 0.12))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 22)
                .padding(.bottom, 16)

                // Main white rounded sheet
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("课外锻炼")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(Color(white: 0.12))
                            .padding(.top, 18)

                        // 阳光跑 + AI运动 cards
                        ZStack(alignment: .topLeading) {
                            HStack(spacing: 8) {
                                // 阳光跑 (Tappable)
                                Button(action: {
                                    navState.openSunshineRun()
                                }) {
                                    ZStack(alignment: .bottomTrailing) {
                                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                                            .fill(
                                                LinearGradient(
                                                    colors: [Color(red: 1.0, green: 0.62, blue: 0.14), Color(red: 0.98, green: 0.45, blue: 0.05)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )

                                        Image(systemName: "shoe.2.fill")
                                            .font(.system(size: 58))
                                            .foregroundColor(.white.opacity(0.18))
                                            .offset(x: -6, y: -10)

                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("阳光跑")
                                                .font(.system(size: 23, weight: .bold))
                                                .foregroundColor(.white)
                                            Text("Running")
                                                .font(.system(size: 12.5, weight: .medium))
                                                .foregroundColor(.white.opacity(0.8))
                                            Spacer()
                                            HStack(spacing: 4) {
                                                Text("即刻开练")
                                                    .font(.system(size: 12, weight: .semibold))
                                                Image(systemName: "play.fill")
                                                    .font(.system(size: 8))
                                            }
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(Capsule().fill(Color(white: 0.12)))
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(14)
                                    }
                                    .frame(height: 122)
                                }
                                .buttonStyle(.plain)

                                // AI运动 (Static)
                                ZStack(alignment: .bottomTrailing) {
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(
                                            LinearGradient(
                                                colors: [Color(red: 0.14, green: 0.78, blue: 1.0), Color(red: 0.04, green: 0.72, blue: 0.98)],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )

                                    Image(systemName: "figure.strengthtraining.traditional")
                                        .font(.system(size: 58))
                                        .foregroundColor(.white.opacity(0.18))
                                        .offset(x: -6, y: -10)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("AI运动")
                                            .font(.system(size: 23, weight: .bold))
                                            .foregroundColor(.white)
                                        Text("AI Sports")
                                            .font(.system(size: 12.5, weight: .medium))
                                            .foregroundColor(.white.opacity(0.8))
                                        Spacer()
                                        HStack(spacing: 4) {
                                            Text("智能启动")
                                                .font(.system(size: 12, weight: .semibold))
                                            Image(systemName: "play.fill")
                                                .font(.system(size: 8))
                                        }
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Capsule().fill(Color(white: 0.12)))
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(14)
                                }
                                .frame(height: 122)
                            }
                            .padding(.top, 12)

                            // Floating badge "做任务得金币"
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 12, height: 12)
                                    .overlay(
                                        Image(systemName: "bolt.fill")
                                            .font(.system(size: 7, weight: .bold))
                                            .foregroundColor(Color(red: 0.98, green: 0.56, blue: 0.12))
                                    )
                                Text("做任务得金币")
                                    .font(.system(size: 10.5, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                            .padding(.horizontal, 9)
                            .padding(.vertical, 4)
                            .background(Capsule().fill(Color(red: 0.98, green: 0.58, blue: 0.16)))
                            .offset(x: 92, y: -2)
                        }

                        // 4 pill buttons
                        HStack(spacing: 12) {
                            sportPill(icon: "flag.fill", title: "活动跑", hasBadge: false)
                            sportPill(icon: "shoe.fill", title: "自由跑", hasBadge: true)
                            sportPill(icon: "chart.bar.fill", title: "跑步排行榜", hasBadge: false)
                            sportPill(icon: "applewatch", title: "运动手表", hasBadge: false)
                        }
                        .padding(.top, 4)

                        Text("校园工具")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundColor(Color(white: 0.12))
                            .padding(.top, 6)

                        // 4x3 Campus Tools Grid
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 22) {
                            ForEach(tools, id: \.title) { item in
                                VStack(spacing: 8) {
                                    ZStack {
                                        Image(systemName: item.icon)
                                            .font(.system(size: 22, weight: .semibold))
                                            .foregroundColor(Color(red: 0.10, green: 0.15, blue: 0.18))
                                            .overlay(
                                                Circle()
                                                    .fill(Color(red: 0.10, green: 0.76, blue: 0.98).opacity(0.85))
                                                    .frame(width: 8, height: 8)
                                                    .offset(x: 8, y: 7)
                                            )
                                    }
                                    .frame(height: 30)

                                    Text(item.title)
                                        .font(.system(size: 12.5))
                                        .foregroundColor(Color(white: 0.28))
                                }
                            }
                        }
                        .padding(.top, 4)
                        .padding(.bottom, 32)
                    }
                    .padding(.horizontal, 16)
                }
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color.white)
                        .ignoresSafeArea(edges: .bottom)
                )
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    private func sportPill(icon: String, title: String, hasBadge: Bool) -> some View {
        VStack(spacing: 7) {
            ZStack(alignment: .topTrailing) {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.18, green: 0.76, blue: 1.0), Color(red: 0.45, green: 0.68, blue: 0.98)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(height: 44)
                    .overlay(
                        Image(systemName: icon)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                    )

                if hasBadge {
                    Circle()
                        .fill(Color(red: 0.98, green: 0.54, blue: 0.14))
                        .frame(width: 17, height: 17)
                        .overlay(
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundColor(.white)
                        )
                        .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                        .offset(x: 2, y: -4)
                }
            }
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(Color(white: 0.22))
        }
        .frame(maxWidth: .infinity)
    }
}
