import SwiftUI

struct MenuView: View {
    @EnvironmentObject var navState: NavigationState
    @State private var showEditSheet = false

    var body: some View {
        ZStack(alignment: .top) {
            LinearGradient(
                colors: [Color(red: 0.89, green: 0.97, blue: 1.0), Color(red: 0.96, green: 0.97, blue: 0.98)],
                startPoint: .top,
                endPoint: .center
            )
            .ignoresSafeArea()

            VStack(spacing: 14) {
                // Close button top right
                HStack {
                    Spacer()
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            navState.showMenu = false
                        }
                    }) {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 34, height: 34)
                            .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
                            .overlay(
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(Color(white: 0.15))
                            )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.top, 8)

                // Student ID Card dark banner (Tappable)
                Button(action: {
                    navState.openStudentCard()
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(red: 0.11, green: 0.14, blue: 0.16))

                        // Subtle sparkle decoration
                        HStack {
                            Spacer()
                            Image(systemName: "sparkle")
                                .font(.system(size: 28))
                                .foregroundColor(Color(red: 0.10, green: 0.55, blue: 0.72).opacity(0.25))
                                .offset(x: -55, y: -12)
                            Image(systemName: "sparkle")
                                .font(.system(size: 46))
                                .foregroundColor(Color(red: 0.10, green: 0.55, blue: 0.72).opacity(0.22))
                                .offset(x: -6, y: 18)
                        }

                        HStack(spacing: 14) {
                            // Blue ID card badge with orange lanyard
                            ZStack(alignment: .top) {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(
                                        LinearGradient(
                                            colors: [Color(red: 0.45, green: 0.88, blue: 1.0), Color(red: 0.14, green: 0.65, blue: 0.98)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 48, height: 34)
                                    .overlay(
                                        HStack(spacing: 4) {
                                            RoundedRectangle(cornerRadius: 3)
                                                .fill(Color.white.opacity(0.85))
                                                .frame(width: 14, height: 18)
                                                .overlay(
                                                    Image(systemName: "person.fill")
                                                        .font(.system(size: 9))
                                                        .foregroundColor(Color(red: 0.14, green: 0.65, blue: 0.98))
                                                )
                                            VStack(alignment: .leading, spacing: 3) {
                                                Capsule().fill(Color.white.opacity(0.85)).frame(width: 16, height: 2.5)
                                                Capsule().fill(Color.white.opacity(0.65)).frame(width: 12, height: 2.5)
                                                Capsule().fill(Color.white.opacity(0.65)).frame(width: 14, height: 2.5)
                                            }
                                        }
                                    )
                                    .offset(y: 6)

                                Image(systemName: "chevron.down")
                                    .font(.system(size: 11, weight: .heavy))
                                    .foregroundColor(Color(red: 0.96, green: 0.65, blue: 0.20))
                            }
                            .frame(width: 50, height: 44)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("我的学生卡")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(Color(red: 0.10, green: 0.74, blue: 0.96))
                                Text("Student ID Card")
                                    .font(.system(size: 11.5, weight: .medium))
                                    .foregroundColor(Color(red: 0.14, green: 0.56, blue: 0.72))
                            }

                            Spacer()

                            HStack(spacing: 4) {
                                Text("查看")
                                    .font(.system(size: 13, weight: .semibold))
                                Image(systemName: "play.fill")
                                    .font(.system(size: 8))
                            }
                            .foregroundColor(Color(red: 0.08, green: 0.15, blue: 0.18))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(Color(red: 0.06, green: 0.75, blue: 1.0)))
                        }
                        .padding(.horizontal, 16)
                    }
                    .frame(height: 86)
                }
                .buttonStyle(.plain)

                // First menu group
                VStack(spacing: 0) {
                    Button(action: { showEditSheet = true }) {
                        menuRow(icon: "hexagon.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "个人设置")
                    }
                    .buttonStyle(.plain)
                    menuRow(icon: "wallet.pass.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "我的钱包")
                    menuRow(icon: "exclamationmark.bubble.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "客服中心")
                    menuRow(icon: "hammer.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "申诉记录")
                    menuRow(icon: "shoeprints.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "浏览记录")
                }
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color.white)
                )

                // Second menu group
                VStack(spacing: 0) {
                    menuRow(icon: "book.closed.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "已购课程")
                    menuRow(icon: "video.fill", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "已购剧集")
                    menuRow(icon: "mappin.and.ellipse", iconAccent: Color(red: 0.12, green: 0.76, blue: 0.98), title: "收货地址")
                }
                .padding(.vertical, 6)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Color.white)
                )

                Spacer()
            }
            .padding(.horizontal, 16)
        }
        .sheet(isPresented: $showEditSheet) {
            EditStudentCardSheet()
        }
    }

    private func menuRow(icon: String, iconAccent: Color, title: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(white: 0.14))
                .frame(width: 24)
                .overlay(
                    Circle()
                        .fill(iconAccent)
                        .frame(width: 6, height: 6)
                        .offset(x: 7, y: 6)
                )

            Text(title)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(Color(white: 0.15))

            Spacer()

            Image(systemName: "play.fill")
                .font(.system(size: 9))
                .foregroundColor(Color(white: 0.65))
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 15)
    }
}
