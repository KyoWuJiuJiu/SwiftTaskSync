# SwiftTaskSync Roadmap

## 1. Credentials & Access

- [x] Enable Reminders entitlement and prompt for EventKit access.
- [x] Register Azure AD app for Microsoft To Do; capture client ID/secret, redirect URI, scopes.
- [x] Store Feishu `app_id`, `app_secret`, base/table IDs, and field IDs (done in `.env`).

## 2. Core Domain & Persistence

- [x] Define a shared `TaskItem` model (ids, title, due date, assignees, followers, status, notes, link, attachments, source metadata).
- [x] Choose persistence (e.g. SQLite file) for change tokens, last-sync timestamps, and Feishu record mappings.
- [x] Build helpers to map between `TaskItem` and Feishu field payloads (option IDs, user IDs, attachments).

## 3. Feishu Bitable Client 哦

- [x] Implement tenant access token flow: `POST /auth/v3/tenant_access_token/internal`.
- [x] Create CRUD wrappers for `/bitable/v1/apps/{app}/tables/{table}/records`.
- [x] Add transformation layer to push/pull `TaskItem` data to Feishu.

## 4. Apple Reminders Integration (EventKit)

- [x] Request `EKEventStore` permissions and handle denial gracefully.
- [x] Fetch reminders incrementally (use completion-based `fetchReminders` or change tokens).
- [x] Normalize Reminder data into `TaskItem` instances (title, alarms → due date, notes, URL, attendees if any).

## 5. Microsoft To Do Integration (Graph API)

- [x] Implement OAuth authorization code flow; persist refresh token securely.
- [x] Wrap `/me/todo/lists` and `/tasks` endpoints for list/read/write/delete.
- [x] Map Graph task fields to `TaskItem` (status, importance, due dates, assignedTo, comments/attachments).

## 6. Sync Coordinator

- [x] Maintain mapping between Reminder IDs / Graph IDs and Feishu record IDs, with last-sync timestamps.
- [x] Detect creates/updates/deletes per source 并同步到 Feishu（单向）；双向冲突解决暂不在当前范围。
- [ ] Batch Feishu updates with retry/backoff; respect rate limits for all APIs and follow-up with Reminders/Graph updates after Feishu writes succeed. _Deferred — 单向低频同步暂不需要。_

## 7. Service Runner

- [x] Decide execution model: keep CLI entry point + external triggers (shortcut script / launchd) for manual + scheduled runs.
- [ ] Schedule periodic polls using Swift concurrency (structured tasks or timers). _Deferred — using launchd for now._
- [x] Add logging and configuration controls（SWIFT_SYNC_LOG_LEVEL / LOG_FILE / DRY_RUN 等环境变量，可输出到文件并支持 Dry-run）。

## 8. Testing & Tooling

- [x] Add `Tests/` target; unit-test payload builders and sync logic with mock clients（FeishuTaskMapperTests、FeishuTaskRepositoryTests 等）。
- [x] Provide scripts/commands for one-off syncs, token refresh, diagnostics.

## 9. Deployment & Docs

- [x] Document setup: environment variables, granting Reminders access, obtaining Graph tokens.
- [x] Optional: wrap as launchd service for background execution on macOS.
- [ ] Monitor token expiry, handle refresh and error reporting (logs or notifications).
