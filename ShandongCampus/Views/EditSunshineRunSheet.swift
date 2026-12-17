import SwiftUI

struct EditSunshineRunSheet: View {
    @Environment(\.dismiss) private var dismiss

    @AppStorage("sr_validCount") private var validCount: String = "13"
    @AppStorage("sr_recordKm") private var recordKm: String = "5.000"
    @AppStorage("sr_totalKm") private var totalKm: String = "5.004km"
    @AppStorage("sr_dateTime") private var dateTime: String = "12/14 17:48"
    @AppStorage("sr_duration") private var duration: String = "00:31:39"
    @AppStorage("sr_pace") private var pace: String = "06'19\""
    @AppStorage("sr_calories") private var calories: String = "337"

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("学期汇总数据")) {
                    fieldRow(title: "有效跑步(次)", text: $validCount)
                }

                Section(header: Text("计入成绩运动记录（离线永久保存）")) {
                    fieldRow(title: "有效里程(Km)", text: $recordKm)
                    fieldRow(title: "本次总里程", text: $totalKm)
                    fieldRow(title: "跑步时间", text: $dateTime)
                    fieldRow(title: "运动时长", text: $duration)
                    fieldRow(title: "平均配速", text: $pace)
                    fieldRow(title: "消耗热量", text: $calories)
                }

                Section {
                    Button(role: .destructive) {
                        validCount = "13"
                        recordKm = "5.000"
                        totalKm = "5.004km"
                        dateTime = "12/14 17:48"
                        duration = "00:31:39"
                        pace = "06'19\""
                        calories = "337"
                    } label: {
                        HStack {
                            Spacer()
                            Text("恢复默认数据")
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("自定义阳光跑数据")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完成") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }

    private func fieldRow(title: String, text: Binding<String>) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            TextField(title, text: text)
                .multilineTextAlignment(.trailing)
        }
    }
}
