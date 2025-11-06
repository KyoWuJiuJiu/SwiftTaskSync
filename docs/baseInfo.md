baseID(appToken): G15QbfxDsa4QScsDEtycmtvWnig
tableID:tblceoB031OEqUnI

tableMeta:
{
"id": "tblceoB031OEqUnI",
"name": "任务管理器",
"isSync": false
}

fieldMeta:
[
{
"id": "fld9Jqk1Vg",
"type": 0,
"name": "同步任务",
"property": null,
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldMCnyvsn",
"type": 1,
"name": "任务评论",
"property": null,
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldbrG3Hmv",
"type": 3,
"name": "任务完成状态",
"property": {
"options": [
{
"id": "optGJ2VFMi",
"name": "未完成",
"color": 33
},
{
"color": 26,
"id": "opt4FhFT65",
"name": "已完成"
}
],
"optionsType": 0
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldrOFVJ4C",
"type": 15,
"name": "链接",
"property": null,
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldV9X8gqb",
"type": 11,
"name": "任务执行者",
"property": {
"multiple": true
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldyxejBMH",
"type": 3,
"name": "项目名称",
"property": {
"options": [
{
"color": 41,
"id": "optPIk8ASJ",
"name": "ABR"
},
{
"id": "optfpvmzJL",
"name": "日常任务",
"color": 48
},
{
"id": "optuiKdlAM",
"name": "Kmart Oct Trip",
"color": 53
},
{
"color": 4,
"id": "optOQoRpcV",
"name": "多维表格插件"
},
{
"color": 0,
"id": "optyl50lsh",
"name": "学习任务"
},
{
"id": "optFlHEggI",
"name": "Kids Mode 透光画",
"color": 1
},
{
"color": 5,
"id": "optHG2ugSa",
"name": "Walmart Chile Display"
},
{
"color": 6,
"id": "optlTT2oIt",
"name": "DTC"
},
{
"color": 7,
"id": "opt3bV94QZ",
"name": "Target 234"
},
{
"color": 8,
"id": "optUjzNz4x",
"name": "DT in 越南"
},
{
"id": "optlfxwoNM",
"name": "D19 Kids Mode",
"color": 9
},
{
"color": 10,
"id": "optHBUUoVP",
"name": "DG Coloring Book"
},
{
"color": 1,
"id": "optd2mL23D",
"name": "字段属性"
},
{
"color": 2,
"id": "opt7Vw0KcA",
"name": "一键创建视图"
},
{
"id": "opt23UHoK0",
"name": "插件-Apple/MS Task 抓取",
"color": 33
}
],
"optionsType": 0
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fld9wVhveK",
"type": 1,
"name": "任务备注",
"property": null,
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldVQ716cd",
"type": 1002,
"name": "更新时间",
"property": {
"dateFormat": "yyyy-MM-dd HH:mm",
"displayTimeZone": false
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldCJUyAje",
"type": 20,
"name": "今/昨/明/后",
"property": {
"formula": "bitable::$table[tblEKIV1Z4ELFvCQ]\n  .FILTER(\n    CurrentValue.$column[fldJ8kiScq] =\n (IFs(\n ROUNDDOWN(TODATE(bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG]) - TODAY(), 0) > 2,\n TODATE(1),\n ROUNDDOWN(TODATE(bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG]) - TODAY(), 0) < -1 &&\n (bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG] != \"\"),\n TODATE(2),\n ROUNDDOWN(TODATE(bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG]) - TODAY(), 0) >= -1 &&\n ROUNDDOWN(TODATE(bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG]) - TODAY(), 0) <= 2,\n bitable::$table[tblceoB031OEqUnI].$field[fld2hzbGCG]\n ))\n )\n .$column[fldIe3fWcq]\n .UNIQUE()",
"dataType": {
"type": 3
},
"formatter": "",
"currencyCode": ""
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldFWfoOTA",
"type": 11,
"name": "任务关注者",
"property": {
"multiple": true
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldp84vYBB",
"type": 17,
"name": "附件",
"property": {
"onlyMobile": false
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fldxpJqJ9a",
"type": 1,
"name": "任务名称",
"property": null,
"isPrimary": true,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
},
{
"id": "fld2hzbGCG",
"type": 5,
"name": "任务截止时间",
"property": {
"dateFormat": "yyyy/MM/dd",
"displayTimeZone": false,
"autoFill": false
},
"isPrimary": false,
"description": {
"disableSyncToFormDesc": false,
"content": null
},
"exInfo": {
"formData": {},
"isDebug": false
}
}
]
