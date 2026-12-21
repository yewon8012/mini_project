# 주민등록연앙인구(연령별)_20261120112303.csv 데이터 활용
USE mini_proj;


-- 1. 60~70대 인구 수
SELECT gu, age65_69, age70_74, age75_79,
age65_69 + age70_74 + age75_79 as total_65_79
FROM older_pop
WHERE sex = '계' AND gu != '소계'
ORDER BY total_65_79 DESC;

-- 송파구, 강서구, 노원구, 강동구

-- 2. 80~100 인구 수

SELECT gu, age80_84 + age85_89 + age90_94 + age95_99 + age100_plus as total_80_100
FROM older_pop
WHERE sex = '계' AND gu != '소계'
ORDER BY total_80_100 DESC;
-- 노원구, 은평구, 강서구, 송파구

-- 전체에서 구별로 차지하는 비율 순위

-- 1. 60~70대, 80+ 인구 비율
SELECT gu, ROUND(a * 100.0 / SUM(a) OVER(), 2) AS ratio_65_79,
ROUND(b * 100.0 / SUM(b) OVER(), 2) AS ratio_80_plus
FROM
(SELECT gu, age65_69 + age70_74 + age75_79 as a,
age80_84 + age85_89 + age90_94 + age95_99 + age100_plus as b
FROM older_pop
WHERE sex = '계' AND gu != '소계') as t
ORDER BY ratio_65_79 DESC;


-- 노원구
