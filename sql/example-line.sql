-- 中性示例：把你的日/周聚合喂成模板契约即可（本文件只是形状示范，不查真实业务表）
-- 输出列: x(标签) s0,s1,...(各系列数值) lb(悬停明细, \n 分行)
SELECT
  gs::date::text AS x,
  0.0::float8 AS s0,
  '' AS lb
FROM generate_series(DATE '2026-01-05', CURRENT_DATE, INTERVAL '1 week') gs
ORDER BY gs;
