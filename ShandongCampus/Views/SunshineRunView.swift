import SwiftUI

struct SunshineRunView: View {
    @EnvironmentObject var navState: NavigationState
    @AppStorage("sc_school") private var school: String = "新疆师范大学"
    @AppStorage("sr_validCount") private var validCount: String = "13"
    @AppStorage("sr_recordKm") private var recordKm: String = "5.000"
    @AppStorage("sr_totalKm") private var totalKm: String = "5.004km"
    @AppStorage("sr_dateTime") private var dateTime: String = "12/14 17:48"
    @AppStorage("sr_duration") private var duration: String = "00:31:39"
    @AppStorage("sr_pace") private var pace: String = "06'19\""
    @AppStorage("sr_calories") private var calories: String = "337"
    @State private var showGiftBanner = true
    @State private var showEditSheet = false

    var body: some View {
        ZStack(alignment: .bottom) {
            // Top sky-blue gradient fading to light gray
            LinearGradient(
                colors: [
                    Color(red: 0.76, green: 0.92, blue: 1.0),
                    Color(red: 0.96, green: 0.97, blue: 0.98)
                ],
                startPoint: .top,
                endPoint: .center
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Navigation bar
                HStack {
                    Button(action: { navState.pop() }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 19, weight: .medium))
                            .foregroundColor(Color(white: 0.12))
                            .frame(width: 36, height: 36, alignment: .leading)
                    }
                    .buttonStyle(.plain)

                    Spacer()

                    Text("2026-2027第一学期")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(Color(white: 0.12))
                        .onTapGesture(count: 2) {
                            showEditSheet = true
                        }

                    Spacer()

                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .font(.system(size: 19, weight: .medium))
                        .foregroundColor(Color(white: 0.15))
                        .frame(width: 36, height: 36, alignment: .trailing)
                }
                .padding(.horizontal, 14)
                .padding(.top, 4)

                ScrollView(showsIndicators: false) {
                    ZStack(alignment: .topLeading) {
                        VStack(alignment: .leading, spacing: 14) {
                            summaryCard
                                .padding(.top, 10)

                            Text("2026秋季运动")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(Color(white: 0.12))
                                .padding(.top, 4)

                            runRecordValid
                            runRecordInvalid

                            Spacer(minLength: 105)
                        }
                        .padding(.horizontal, 14)

                        // Left vertical watermark "7513164 8.8.5"
                        Text("7513164 8.8.5")
                            .font(.system(size: 9.5, weight: .medium))
                            .foregroundColor(Color(white: 0.45).opacity(0.65))
                            .rotationEffect(.degrees(90))
                            .offset(x: -26, y: 295)
                    }
                }
            }

            // Floating gift box mascot
            if showGiftBanner {
                HStack {
                    Spacer()
                    ZStack(alignment: .topTrailing) {
                        Image("gift_mascot")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 68, height: 68)

                        Button(action: { showGiftBanner = false }) {
                            Circle()
                                .fill(Color.black.opacity(0.45))
                                .frame(width: 18, height: 18)
                                .overlay(
                                    Image(systemName: "xmark")
                                        .font(.system(size: 9, weight: .bold))
                                        .foregroundColor(.white)
                                )
                        }
                        .buttonStyle(.plain)
                        .offset(x: 2, y: -2)
                    }
                    .padding(.trailing, 14)
                    .padding(.bottom, 78)
                }
            }

            bottomActionBar
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showEditSheet) {
            EditSunshineRunSheet()
        }
    }

    // MARK: - Main Summary Card
    private var summaryCard: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 6) {
                        Image(systemName: "diamond.fill")
                            .font(.system(size: 9))
                            .foregroundColor(Color(red: 0.98, green: 0.56, blue: 0.14))
                        Text("\(school)阳光跑")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(Color(red: 0.12, green: 0.22, blue: 0.30))
                    }

                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Spacer()
                        Text("目标")
                            .font(.system(size: 13))
                            .foregroundColor(Color(white: 0.25))
                        Text("60")
                            .font(.system(size: 32, weight: .heavy, design: .rounded))
                            .foregroundColor(Color(white: 0.1))
                        Text("km")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(white: 0.18))
                        Spacer()
                    }
                    .padding(.trailing, 24)

                    // Progress row
                    VStack(spacing: 6) {
                        HStack {
                            Text("当前目标进度：100.00%")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(red: 0.08, green: 0.42, blue: 0.65))
                            Spacer()
                            HStack(spacing: 2) {
                                Text("60.0km")
                                    .foregroundColor(Color(red: 0.98, green: 0.46, blue: 0.10))
                                    .fontWeight(.semibold)
                                Text("/ 60km")
                                    .foregroundColor(Color(white: 0.3))
                            }
                            .font(.system(size: 12))
                        }

                        ZStack(alignment: .trailing) {
                            Capsule()
                                .fill(Color(red: 0.06, green: 0.54, blue: 0.98))
                                .frame(height: 7)
                            Circle()
                                .fill(Color.white)
                                .frame(width: 4, height: 4)
                                .padding(.trailing, 2)
                        }
                    }

                    // Coins & Exemption card
                    HStack(spacing: 0) {
                        HStack(spacing: 8) {
                            Circle()
                                .fill(Color(red: 1.0, green: 0.80, blue: 0.15))
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Image(systemName: "bolt.fill")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.white)
                                )
                            VStack(alignment: .leading, spacing: 2) {
                                HStack(spacing: 3) {
                                    Text("闪金币")
                                        .font(.system(size: 13))
                                        .foregroundColor(Color(white: 0.25))
                                    Image(systemName: "play.fill")
                                        .font(.system(size: 7))
                                        .foregroundColor(Color(red: 0.18, green: 0.38, blue: 0.54))
                                }
                                Text("(3050)")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color(white: 0.35))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)

                        Divider().frame(height: 28)

                        HStack(spacing: 8) {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color(red: 0.35, green: 0.92, blue: 0.55), Color(red: 0.14, green: 0.78, blue: 0.42)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 28, height: 28)
                                .overlay(
                                    Text("免")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.white)
                                )
                            VStack(alignment: .leading, spacing: 2) {
                                HStack(spacing: 3) {
                                    Text("免打卡")
                                        .font(.system(size: 13))
                                        .foregroundColor(Color(white: 0.25))
                                    Image(systemName: "play.fill")
                                        .font(.system(size: 7))
                                        .foregroundColor(Color(red: 0.18, green: 0.38, blue: 0.54))
                                }
                                Text("(9)")
                                    .font(.system(size: 12))
                                    .foregroundColor(Color(white: 0.35))
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.leading, 14)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color.white.opacity(0.75))
                    )
                }
                .padding(16)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.85, green: 0.98, blue: 0.92), Color(red: 0.74, green: 0.92, blue: 0.99)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

                // White bottom stats row
                HStack(spacing: 0) {
                    VStack(spacing: 4) {
                        Text(validCount)
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(Color(white: 0.12))
                        Text("有效跑步 (次)")
                            .font(.system(size: 12))
                            .foregroundColor(Color(white: 0.52))
                    }
                    .frame(maxWidth: .infinity)

                    Divider().frame(height: 30)

                    VStack(spacing: 4) {
                        HStack(alignment: .firstTextBaseline, spacing: 2) {
                            Text("0")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                            Text("km /")
                                .font(.system(size: 13))
                            Text("0")
                                .font(.system(size: 22, weight: .bold, design: .rounded))
                            Text("次")
                                .font(.system(size: 13))
                        }
                        .foregroundColor(Color(white: 0.12))

                        HStack(spacing: 3) {
                            Text("跑步奖励")
                                .font(.system(size: 12))
                                .foregroundColor(Color(white: 0.52))
                            Image(systemName: "play.fill")
                                .font(.system(size: 7))
                                .foregroundColor(Color(white: 0.55))
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding(.vertical, 14)
                .background(Color.white)
            }
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 3)

            // 3D Target badge top-right
            Image("target_badge")
                .resizable()
                .scaledToFit()
                .frame(width: 82, height: 82)
                .offset(x: 4, y: -18)
        }
        .onLongPressGesture {
            showEditSheet = true
        }
    }

    // MARK: - Run Records
    private var runRecordValid: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text(recordKm)
                        .font(.system(size: 22, weight: .semibold, design: .rounded))
                    Text("Km")
                        .font(.system(size: 14, weight: .medium))
                }
                .foregroundColor(Color(white: 0.1))

                Text("计入成绩")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Color(red: 0.10, green: 0.55, blue: 0.98)))
            }

            HStack {
                Text("本次总里程 \(totalKm)")
                    .font(.system(size: 13.5))
                    .foregroundColor(Color(white: 0.25))
                Spacer()
                Text(dateTime)
                    .font(.system(size: 12))
                    .foregroundColor(Color(white: 0.52))
            }

            HStack(spacing: 24) {
                metricItem(icon: "clock.fill", text: duration)
                metricItem(icon: "bolt.fill", text: pace)
                metricItem(icon: "flame.fill", text: calories)
            }
            .padding(.top, 2)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white)
        )
        .onLongPressGesture {
            showEditSheet = true
        }
    }

    private var runRecordInvalid: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    Text("0.411")
                        .font(.system(size: 22, weight: .semibold, design: .rounded))
                    Text("Km")
                        .font(.system(size: 14, weight: .medium))
                }
                .foregroundColor(Color(red: 0.85, green: 0.20, blue: 0.20))

                Text("无效")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(Color(red: 0.85, green: 0.18, blue: 0.18)))
            }

            HStack {
                Text("本次总里程 0.411km")
                    .font(.system(size: 13.5))
                    .foregroundColor(Color(white: 0.25))
                Spacer()
                Text("12/13 15:04")
                    .font(.system(size: 12))
                    .foregroundColor(Color(white: 0.52))
            }

            HStack(spacing: 24) {
                metricItem(icon: "clock.fill", text: "00:05:00")
                metricItem(icon: "bolt.fill", text: "12'10\"")
                metricItem(icon: "flame.fill", text: "28")
            }
            .padding(.top, 2)

            Divider().opacity(0.5)

            HStack(spacing: 3) {
                Text("本次跑步无效 / 不可申诉, 无效原因")
                    .font(.system(size: 12.5))
                Image(systemName: "chevron.right")
                    .font(.system(size: 10))
            }
            .foregroundColor(Color(red: 0.78, green: 0.24, blue: 0.24))
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.white)
        )
    }

    private func metricItem(icon: String, text: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(Color(white: 0.62))
            Text(text)
                .font(.system(size: 12.5))
                .foregroundColor(Color(white: 0.45))
        }
    }

    // MARK: - Bottom Bar with GO Circle
    private var bottomActionBar: some View {
        ZStack(alignment: .bottom) {
            HStack(spacing: 0) {
                bottomTool(icon: "book.closed.fill", color: Color(red: 0.22, green: 0.74, blue: 0.98), title: "学校规则")
                bottomTool(icon: "safari.fill", color: Color(red: 0.16, green: 0.76, blue: 0.96), title: "跑步指引")

                Spacer().frame(width: 82)

                bottomTool(icon: "iphone", color: Color(red: 0.16, green: 0.76, blue: 0.96), title: "手机设置")
                bottomTool(icon: "headphones.circle.fill", color: Color(red: 0.22, green: 0.74, blue: 0.98), title: "联系客服")
            }
            .padding(.top, 10)
            .padding(.bottom, 6)
            .background(Color.white.ignoresSafeArea(edges: .bottom))
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: -2)

            // Center protruding GO button
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color(red: 1.0, green: 0.64, blue: 0.14), Color(red: 0.98, green: 0.50, blue: 0.04)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 76, height: 76)
                .overlay(Circle().stroke(Color.white, lineWidth: 3.5))
                .overlay(
                    VStack(spacing: 1) {
                        Text("GO")
                            .font(.system(size: 24, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                        Text("开始跑步")
                            .font(.system(size: 10.5, weight: .medium))
                            .foregroundColor(.white)
                    }
                )
                .shadow(color: Color.orange.opacity(0.30), radius: 8, x: 0, y: 3)
                .offset(y: -8)
        }
    }

    private func bottomTool(icon: String, color: Color, title: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
            Text(title)
                .font(.system(size: 10.5))
                .foregroundColor(Color(white: 0.3))
        }
        .frame(maxWidth: .infinity)
    }
}
