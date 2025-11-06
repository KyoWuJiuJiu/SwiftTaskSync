#!/bin/zsh

# 进入项目目录后执行一次完整的同步流程。
# 可以直接在终端运行，也可供快捷指令 / launchd 调用。

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$SCRIPT_DIR/.."

cd "$REPO_ROOT/SwiftTaskSync-MSTask and Apple Reminder" || exit 1

# 根据需要调整 LIMIT_*，0 表示不限制。
LIMIT_REMINDERS=0 LIMIT_TODO=0 swift run SwiftTaskSyncMain
