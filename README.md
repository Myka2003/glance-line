# glance-line

Glance 通用多系列折线图组件 —— 时间主键的二维投影。
不绑定业务域：传入 `x + N 条系列列 + labels` 帧列，
就渲染成多线折线（null 断线、原生 popover 悬停点、中文/通用 x 标签由数据决定）。

## 文件

| 文件 | 说明 |
|---|---|
| `line-widget.yml` | 运动负荷示例 widget（周时长折线，Grafana 数据源） |
| `line-template.txt` | 纯模板片段（数据源无关） |
| `line.css` | 横滑容器 + 悬停浮层样式（并入 `theme.custom-css-file`） |
| `sql/example-line.sql` | 契约形状示范（业务查询放你的数据仓库） |

## 数据契约

```text
POST {Grafana}/api/ds/query
→ results.<refId>.frames[0].data.values = [
    xs[], s0[], s1[], ..., labels[]
  ]
  xs:     x 轴标签（日期文本）
  s*:     每系列数值(float)；null/空串断线不连
  labels: 悬停明细纯文本（\n 分行），与 xs 同序
```

## 快速接入

1. 把 `line-widget.yml` 的 `rawSql` 换成你的聚合 SQL（契约见上）。
2. Bearer Token 换成你的 `${YOUR_TOKEN}`；`options.unit/legend` 按需。
3. 把 `line.css` 并入 Glance 的 `theme.custom-css-file`。
4. 粘进 `glance.yml` 对应页面的 `columns[].widgets`。

## 设计原则

- 时间是主键，折线是投影：与 heatmap 同一帧列契约、同一套悬停规范。
- 系列列数即系列数，模板不写业务名；颜色按列序轮转 8 色板。
