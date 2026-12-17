import SwiftUI

struct StudentCardView: View {
    @EnvironmentObject var navState: NavigationState
    @State private var showEditSheet = false

    @AppStorage("sc_name") private var name: String = "卢禹安"
    @AppStorage("sc_studentId") private var studentId: String = "202310024046"
    @AppStorage("sc_school") private var school: String = "新疆师范大学"
    @AppStorage("sc_grade") private var grade: String = "2023级"
    @AppStorage("sc_college") private var college: String = "数学科学学院"
    @AppStorage("sc_className") private var className: String = "信息与计算科学 2023-6班"

    var body: some View {
        ZStack(alignment: .top) {
            // Subtle light gray-blue map background
            Color(red: 0.93, green: 0.94, blue: 0.96)
                .ignoresSafeArea()

            // Map watermark lines at bottom
            VStack {
                Spacer()
                ZStack {
                    Path { path in
                        path.move(to: CGPoint(x: 40, y: 80))
                        path.addLine(to: CGPoint(x: 180, y: 20))
                        path.addLine(to: CGPoint(x: 340, y: 120))
                        path.move(to: CGPoint(x: 90, y: 260))
                        path.addLine(to: CGPoint(x: 190, y: 160))
                        path.addLine(to: CGPoint(x: 360, y: 190))
                    }
                    .stroke(Color.white.opacity(0.65), lineWidth: 10)

                    VStack {
                        Spacer()
                        HStack {
                            Text("For You")
                                .font(.system(size: 10))
                                .foregroundColor(Color(white: 0.72))
                                .padding(.leading, 46)
                            Spacer()
                            VStack(spacing: 2) {
                                Image(systemName: "mappin.circle.fill")
                                    .font(.system(size: 26))
                                    .foregroundColor(Color(red: 0.80, green: 0.82, blue: 0.88))
                                Text("sports")
                                    .font(.system(size: 9))
                                    .foregroundColor(Color(white: 0.72))
                            }
                            .padding(.trailing, 95)
                        }
                        .padding(.bottom, 34)
                    }
                }
                .frame(height: 320)
            }
            .ignoresSafeArea()

            VStack(spacing: 14) {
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

                    Text("学生卡")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(Color(white: 0.1))
                        .onTapGesture(count: 2) {
                            showEditSheet = true
                        }

                    Spacer()

                    Color.clear.frame(width: 36, height: 36)
                }
                .padding(.horizontal, 14)
                .padding(.top, 4)

                // Student ID Card
                VStack(spacing: 0) {
                    // Top slate-blue header
                    ZStack(alignment: .topLeading) {
                        LinearGradient(
                            colors: [
                                Color(red: 0.25, green: 0.34, blue: 0.44),
                                Color(red: 0.36, green: 0.44, blue: 0.53)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )

                        // Subtle orbital arc
                        Circle()
                            .stroke(Color.white.opacity(0.08), lineWidth: 22)
                            .frame(width: 260, height: 260)
                            .offset(x: 110, y: 20)

                        HStack(alignment: .top, spacing: 14) {
                            Image("user_avatar")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 52, height: 52)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white.opacity(0.35), lineWidth: 1.5))

                            VStack(alignment: .leading, spacing: 5) {
                                Text(name)
                                    .font(.system(size: 19, weight: .semibold))
                                    .foregroundColor(.white)
                                Text(studentId)
                                    .font(.system(size: 13.5, weight: .regular))
                                    .foregroundColor(.white.opacity(0.9))
                                Text(school)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white.opacity(0.95))
                                    .padding(.top, 2)
                                Text(grade)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white.opacity(0.95))
                                Text(college)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white.opacity(0.95))
                                Text(className)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white.opacity(0.95))
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 20)
                    }
                    .frame(height: 184)
                    .clipped()

                    // Bottom white QR code area
                    HStack {
                        VStack(spacing: 8) {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(Color(red: 0.16, green: 0.57, blue: 0.96))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: "qrcode")
                                        .font(.system(size: 22, weight: .semibold))
                                        .foregroundColor(.white)
                                )
                            Text("我的二维码")
                                .font(.system(size: 13))
                                .foregroundColor(Color(white: 0.35))
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 22)
                    .padding(.vertical, 22)
                    .background(Color.white)
                }
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
                .padding(.horizontal, 12)
                .onLongPressGesture {
                    showEditSheet = true
                }

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showEditSheet) {
            EditStudentCardSheet()
        }
    }
}
