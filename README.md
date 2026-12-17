# 闪动校园（iOS 离线版）

原生 SwiftUI iOS 应用，纯离线运行，无需联网。

## 已实现页面与跳转流程

1. **首页 (`HomeView`)**
   - 点击底部 Tab「我的」→ 进入 **我的**
   - 点击快捷入口「运动」→ 进入 **课外锻炼 / 校园工具**
2. **我的 (`ProfileView`)**
   - 点击左上角菜单图标 `≡` → 打开 **菜单页**
   - 点击底部 Tab「首页」→ 返回 **首页**
3. **菜单页 (`MenuView`)**
   - 点击「我的学生卡 / 查看 ▶」→ 进入 **学生卡**
   - 点击右上角 `×` → 返回 **我的**
4. **学生卡 (`StudentCardView`)**
   - 展示姓名、学号、学院、班级及二维码入口；点击左上角 `<` 返回
5. **课外锻炼 (`SportsHubView`)**
   - 点击橙色「阳光跑 / 即刻开练 ▶」→ 进入 **阳光跑详情**
   - 点击左上角 `<` 返回 **首页**
6. **阳光跑详情 (`SunshineRunView`)**
   - 展示 2026-2027 第一学期 60km 达标进度、闪金币/免打卡、2026秋季运动记录及底部 GO 栏；点击左上角 `<` 返回

## 如何打出苹果 `.ipa` 安装包

由于当前开发环境为 Windows，系统无法本地调用 Xcode 编译 iOS 二进制文件。项目已内置完整的 Xcode 工程与 GitHub Actions 自动打包配置：

1. 将本目录推送到任意 GitHub 仓库（公开或私有均可）。
2. 在仓库页面的 **Actions** 标签下运行 **Build iOS IPA**（或 push 后自动触发）。
3. 构建完成后（约 1-2 分钟），在 Artifacts 中直接下载 **`ShandongCampus.ipa`**。
4. 使用 **Sideloadly / AltStore / 爱思助手 / TrollStore** 签名并安装到 iPhone 即可。

如有 Mac，也可直接用 Xcode 打开 `ShandongCampus.xcodeproj` 连接 iPhone 真机运行或 Archive 导出 `.ipa`。
