
-- ==========================================================
-- 04_kpi_queries.sql
-- Executive KPI Queries
-- ==========================================================

-- KPI 1
SELECT COUNT(*) AS total_records FROM socialbuzz;

-- KPI 2
SELECT COUNT(DISTINCT user_id) AS unique_users FROM socialbuzz;

-- KPI 3
SELECT COUNT(DISTINCT content_id) AS unique_content FROM socialbuzz;

-- KPI 4
SELECT ROUND(AVG(score),2) AS avg_engagement_score FROM socialbuzz;

-- KPI 5
SELECT SUM(score) AS total_engagement FROM socialbuzz;

-- KPI 6
SELECT sentiment,
       COUNT(*) reactions,
       ROUND(100.0*COUNT(*)/SUM(COUNT(*)) OVER(),2) pct
FROM socialbuzz
GROUP BY sentiment
ORDER BY reactions DESC;

-- KPI 7
SELECT category,
       SUM(score) total_engagement
FROM socialbuzz
GROUP BY category
ORDER BY total_engagement DESC
LIMIT 5;

-- KPI 8
SELECT content_type,
       SUM(score) total_engagement
FROM socialbuzz
GROUP BY content_type
ORDER BY total_engagement DESC;

-- KPI 9
SELECT reaction_type,
       COUNT(*) total_reactions
FROM socialbuzz
GROUP BY reaction_type
ORDER BY total_reactions DESC;

-- KPI 10
SELECT DATE_TRUNC('month',date_time) AS month,
       SUM(score) engagement
FROM socialbuzz
GROUP BY month
ORDER BY month;
