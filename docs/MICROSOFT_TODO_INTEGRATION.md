Microsoft To Do 集成指南
本文档提供了注册 Azure AD 应用以集成 Microsoft To Do API 的说明。
前提条件
一个 Microsoft 账户（个人或工作/学校）
访问 Azure 门户 (https://portal.azure.com)
步骤 1: 注册 Azure AD 应用
导航到 Azure 门户
进入 "Azure Active Directory" > "应用注册"
点击 "新建注册"
填写表单：
名称：SwiftTaskSync
支持的账户类型：任何组织目录中的账户（任何 Azure AD 目录 - 多租户）和个人 Microsoft 账户（例如 Skype、Xbox）
重定向 URI（可选）：
类型：公共客户端/原生（移动和桌面）
URI：`msauth.com.your.bundle.identifier://auth`
点击 "注册"
步骤 2: 获取应用凭证
注册后，您将被重定向到应用概览页面。请记下以下信息：
应用程序（客户端）ID - 这是您的 CLIENT_ID
目录（租户）ID - 这是您的 TENANT_ID
步骤 3: 配置 API 权限
在左侧边栏中点击 "API 权限"
点击 "添加权限"
选择 "Microsoft Graph"
选择 "委派的权限"，添加：
- `Tasks.ReadWrite`
- `offline_access`
- `openid`
- `profile`
- `User.Read`
如果需要应用拥有后台访问（当前 To Do API 尚不支持 app-only 操作），也可以勾选 `Tasks.ReadWrite.All` 之类的应用程序权限备用。
点击 "添加权限"
点击 "为 您的租户 授予管理员同意"（如果您有管理员权限）
步骤 4: 配置身份验证设置
在左侧边栏中点击 "身份验证"
在 "平台配置" 下，点击 "添加平台"
选择 "移动和桌面应用程序"
添加前面定义的重定向 URI。

在 "高级设置" 下：将 **允许公共客户端流** 设为 “是”。
步骤 5: 配置 `.env`
项目中读取以下环境变量：
```
MS_TODO_CLIENT_ID=<应用程序(客户端)ID>
MS_TODO_TENANT_ID=<目录(租户)ID>
MS_TODO_CLIENT_SECRET=<客户端密码值，可选，用于未来扩展>
MS_TODO_REDIRECT_URI=msauth.com.your.bundle.identifier://auth
MS_TODO_SCOPES=Tasks.ReadWrite offline_access openid profile User.Read

# 可选：控制同步范围
MS_TODO_INCLUDE_LISTS=Flagged Emails,日常任务   # 只同步指定名称的列表（大小写不敏感）
MS_TODO_INCLUDE_LIST_IDS=<list-id-1>,<list-id-2> # 或按 Graph 返回的列表 ID 限制
MS_TODO_LIMIT_PER_LIST=10                        # 每个列表最多抓取的任务条数（留空或负数表示不限制）
```

实现注意事项

Microsoft To Do 目前只支持 **委托权限**。项目在 `MicrosoftToDoIntegration` 模块内实现了 **设备码流 (Device Code Flow)**：
- 运行 `MicrosoftToDoUtils.displayTaskLists()` 时，如果本地没有令牌，会在终端打印登录网址和用户代码。
- 在浏览器中访问 `https://microsoft.com/devicelogin`，输入代码，登录后授权即可。
- 授权成功后会保存 `access_token` 和 `refresh_token` 到 `~/Library/Application Support/SwiftTaskSync/ms_todo_tokens.json`（或对应平台路径）。
- 之后工具会自动刷新访问令牌，无需再次登录；如需重新授权，可调用 `MicrosoftToDoUtils.resetStoredTokens()` 删除本地缓存。

授权成功后，可以在终端看到任务列表、任务条目，或调用 `MicrosoftToDoUtils.createTestTask()` 在默认列表创建测试任务。
Microsoft To Do API 端点
任务操作的关键端点：
获取任务列表：GET https://graph.microsoft.com/v1.0/me/todo/lists
获取列表中的任务：GET https://graph.microsoft.com/v1.0/me/todo/lists/{list-id}/tasks
创建任务：POST https://graph.microsoft.com/v1.0/me/todo/lists/{list-id}/tasks
更新任务：PATCH https://graph.microsoft.com/v1.0/me/todo/lists/{list-id}/tasks/{task-id}
删除任务：DELETE https://graph.microsoft.com/v1.0/me/todo/lists/{list-id}/tasks/{task-id}
下一步
将 CLIENT_ID 和 TENANT_ID 存储在您的 .env 文件中
实现 OAuth 流程处理器
创建 Microsoft To Do API 客户端
将 Graph 任务字段映射到 TaskItem 模型
