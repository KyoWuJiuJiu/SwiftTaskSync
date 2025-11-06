# Enabling Apple Reminders Access

To work with EventKit on macOS you must both request runtime permission and sign the executable with the Reminders entitlement.

## 1. Prerequisites
- Apple Developer account (even for local signing you can use a free Apple ID).
- macOS 13+ with Xcode command-line tools.
- `Config/SwiftTaskSync.entitlements` (included in this repo) granting `com.apple.security.personal-information.reminders`.

## 2. Provide a Usage Description
macOS will only show the Reminders permission dialog if the binary contains the `NSRemindersUsageDescription` key. When running the package through Xcode:

1. Open the package in Xcode (`File → Open... → select project folder`).
2. Select the executable target.
3. In **Build Settings**, set `Info.plist File` to a new file (e.g. `Config/Info.plist`).
4. Create that plist with the key `NSRemindersUsageDescription` and a user-facing message (e.g. `"SwiftTaskSync needs access to Reminders to sync tasks."`).

For command-line builds, you can generate the binary, then use `plutil` to inject the usage description into the embedded Info.plist:

```bash
swift build -c release
plutil -replace NSRemindersUsageDescription -string "SwiftTaskSync needs Reminders access to sync tasks." \
    .build/release/SwiftTaskSync-MSTask\ and\ Apple\ Reminder
```

## 3. Request Access in Code
EventKit requires a runtime prompt. Inside `main` call:

```swift
import EventKit

let store = EKEventStore()
store.requestAccess(to: .reminder) { granted, error in
    // handle permission / error
}
```

Ensure this is executed before attempting to read/write reminders.

## 4. Sign the Binary with the Entitlement
After building, sign the executable using the included entitlements file:

```bash
swift build -c release
codesign --force --sign - \
  --entitlements Config/SwiftTaskSync.entitlements \
  .build/release/SwiftTaskSync-MSTask\ and\ Apple\ Reminder
```

The `-` identity applies ad-hoc signing suitable for local development. When distributing, sign with a valid Developer ID certificate.

## 5. First Run
On first execution the OS should show the Reminders permission dialog. Grant access; you can manage it later under **System Settings → Privacy & Security → Reminders**.

If the prompt does not appear, verify:
- The binary has `NSRemindersUsageDescription` in its Info.plist.
- The codesign step succeeded with the entitlement.
- You cleaned previous TCC decisions (`tccutil reset Reminders <bundle-id>`).

Once granted, EventKit calls will succeed and the sync service can interact with Apple Reminders.

## 6. VS Code / Scripted Launch
如果习惯在 VS Code 中工作，可以使用仓库附带的脚本自动完成编译、签名并通过 Terminal.app 启动可执行文件：

```bash
chmod +x "SwiftTaskSync-MSTask and Apple Reminder/scripts/run-reminders.sh" # 首次需要赋执行权限
"SwiftTaskSync-MSTask and Apple Reminder/scripts/run-reminders.sh"
```

脚本会：

- 使用嵌入的 `Config/Info.plist` 构建 release 版本；
- 用 `Config/SwiftTaskSync.entitlements` 为产物签名；
- 通过 AppleScript 打开 Terminal 并执行 `REQUEST_REMINDERS_ACCESS=1 …`，从而触发/复用系统授权。

这样就算在 VS Code 里点击运行，也能确保真正的宿主进程满足 TCC 对 usage description 的要求。
