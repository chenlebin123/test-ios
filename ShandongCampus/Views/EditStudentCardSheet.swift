import SwiftUI

struct EditStudentCardSheet: View {
    @Environment(\.dismiss) private var dismiss

    @AppStorage("sc_name") private var name: String = "卢禹安"
    @AppStorage("sc_studentId") private var studentId: String = "202310024046"
    @AppStorage("sc_school") private var school: String = "新疆师范大学"
    @AppStorage("sc_grade") private var grade: String = "2023级"
    @AppStorage("sc_college") private var college: String = "数学科学学院"
    @AppStorage("sc_className") private var className: String = "信息与计算科学 2023-6班"

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("学生卡信息（离线永久保存）")) {
                    fieldRow(title: "姓名", text: $name)
                    fieldRow(title: "学号", text: $studentId)
                    fieldRow(title: "学校", text: $school)
                    fieldRow(title: "年级", text: $grade)
                    fieldRow(title: "学院", text: $college)
                    fieldRow(title: "班级", text: $className)
                }

                Section {
                    Button(role: .destructive) {
                        name = "卢禹安"
                        studentId = "202310024046"
                        school = "新疆师范大学"
                        grade = "2023级"
                        college = "数学科学学院"
                        className = "信息与计算科学 2023-6班"
                    } label: {
                        HStack {
                            Spacer()
                            Text("恢复默认信息")
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("自定义学生卡")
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
                .frame(width: 48, alignment: .leading)
            TextField(title, text: text)
                .multilineTextAlignment(.trailing)
        }
    }
}
