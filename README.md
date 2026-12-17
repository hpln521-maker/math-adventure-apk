# 数学闯关 App（河北承德地区教材适配）

Flutter 移动端，小学→初中→高一循序渐进补基础。4大章节，每章多小关+1个Boss关，一关一知识点，5题起，答错只给思路不给答案，连续答错自动降难度换基础题。本地存储进度/星星/金币/错题，无服务器。

## 已实现
- 4大章节：小学冀教版核心、初中人教版基础、高一人教A版基础、综合奖励关
- 星星/金币/经验/成就徽章、过关鼓励弹窗、达标解锁下一关
- 独立错题本（重测正确后清除）、设置面板（难度、提示开关）
- 5条调试指令的代码钩子（见 DEBUG_COMMANDS.md）

## 打包安卓APK详细步骤（Ubuntu/proot 环境）

1. 安装 Flutter SDK：
   ```bash
   git clone https://github.com/flutter/flutter.git -b stable /opt/flutter
   export PATH=/opt/flutter/bin:$PATH
   export PUB_HOSTED_URL=https://pub.flutter-io.cn
   export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
   flutter doctor
   ```
2. 安装 Android SDK（命令行工具）：
   - 下载 Android commandline-tools，设 `ANDROID_HOME=/opt/android-sdk`
   - `sdkmanager "platforms;android-33" "build-tools;33.0.2"`
   - 用 `flutter config --android-sdk $ANDROID_HOME` 配置
3. 安装依赖：
   ```bash
   cd /root/workspace/math_adventure
   flutter pub get
   ```
4. 检查环境：
   ```bash
   flutter doctor -v
   ```
5. 打包 APK：
   ```bash
   flutter create --org com.example --project-name math_adventure . 2>/dev/null || true
   flutter pub get
   flutter build apk --release
   ```
   产物：`build/app/outputs/flutter-apk/app-release.apk`
6. 安装到手机：
   ```bash
   adb install build/app/outputs/flutter-apk/app-release.apk
   ```
   或把 APK 复制到 `/sdcard/Download/DSH-Go/` 后在手机文件管理器中点击安装。

## 调试指令速查
见 `DEBUG_COMMANDS.md`。
