# 飞书多维表格（Bitable v1）API 对照文档

以下接口均基于飞书开放平台 bitable v1 版本，适用于多维表格（Bitable）应用。

---

## 1. 获取多维表格应用列表 (List Apps)

**Method:** `GET`  
**URL:** `/open-apis/bitable/v1/apps`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Description:** 获取当前租户下所有多维表格应用。

---

## 2. 获取应用下的所有表格 (List Tables)

**Method:** `GET`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Path Params:**

- `app_token`: 表格应用的唯一标识

**Response Example:**

```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "items": [{ "table_id": "tblxxxx", "name": "任务列表" }]
  }
}
```

---

## 3. 获取字段列表 (List Fields)

**Method:** `GET`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables/:table_id/fields`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Path Params:**

- `app_token`: 应用 ID
- `table_id`: 表格 ID

**Response Example:**

```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "items": [{ "field_id": "fldxxxx", "name": "任务名称", "type": "text" }]
  }
}
```

---

## 4. 创建记录 (Create Record)

**Method:** `POST`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables/:table_id/records`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Path Params:**

- `app_token`: 应用 ID
- `table_id`: 表格 ID

**Request Body Example:**

```json
{
  "fields": {
    "任务名称": "拜访潜在客户",
    "状态": "未开始",
    "负责人": [{ "id": "ou_123456" }],
    "日期": 1700000000000
  }
}
```

**Response Example:**

```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "record": {
      "record_id": "recXXXX",
      "fields": { "任务名称": "拜访潜在客户", "状态": "未开始" }
    }
  }
}
```

---

## 5. 获取记录列表 (List Records)

**Method:** `GET`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables/:table_id/records`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Query Params:**

- `page_size`: 每页数量 (默认 20)
- `page_token`: 翻页标识

**Response Example:**

```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "items": [
      { "record_id": "recxxxx", "fields": { "任务名称": "A", "状态": "完成" } }
    ]
  }
}
```

---

## 6. 更新记录 (Update Record)

**Method:** `PATCH`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables/:table_id/records/:record_id`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Path Params:**

- `app_token`: 应用 ID
- `table_id`: 表格 ID
- `record_id`: 记录 ID

**Request Body Example:**

```json
{ "fields": { "状态": "完成" } }
```

**Response Example:**

```json
{ "code": 0, "msg": "success" }
```

---

## 7. 删除记录 (Delete Record)

**Method:** `DELETE`  
**URL:** `/open-apis/bitable/v1/apps/:app_token/tables/:table_id/records/:record_id`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: application/json
```

**Path Params:**

- `app_token`: 应用 ID
- `table_id`: 表格 ID
- `record_id`: 要删除的记录 ID

**Response Example:**

```json
{ "code": 0, "msg": "success" }
```

---

## 8. 上传文件 (Upload File)

**Method:** `POST`  
**URL:** `/open-apis/drive/v1/files/upload_all`  
**Headers:**

```
Authorization: Bearer {tenant_access_token}
Content-Type: multipart/form-data
```

**Body (FormData):**

- `file_name`: 文件名
- `file`: 文件内容

**Response Example:**

```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "file_token": "DRiFbwaKsoZaLax4WKZbEGCccoe"
  }
}
```

---

> 所有请求需携带有效的 `tenant_access_token`。  
> Base URL: `https://open.feishu.cn`  
> 文档参考：[飞书开放平台 - Bitable API](https://open.feishu.cn/document/server-docs/docs/bitable-v1/app/update)
