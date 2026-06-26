-- =============================================================
-- 05_advanced_analytics.sql
-- SocialBuzz Advanced PostgreSQL Analytics
-- =============================================================

-- =============================================================
-- Business Question 1
-- =============================================================
WITH category_summary AS (
SELECT category,
       SUM(score) AS total_engagement,
       AVG(score) AS avg_score
FROM socialbuzz
GROUP BY category)
SELECT *,
RANK() OVER(ORDER BY total_engagement DESC) AS category_rank
FROM category_summary;

-- =============================================================
-- Business Question 2
-- =============================================================
SELECT DATE_TRUNC('month',date_time) AS month,
SUM(score) AS engagement,
LAG(SUM(score)) OVER(ORDER BY DATE_TRUNC('month',date_time)) AS previous_month
FROM socialbuzz
GROUP BY month
ORDER BY month;

-- =============================================================
-- Business Question 3
-- =============================================================
SELECT user_id,
SUM(score) engagement,
NTILE(4) OVER(ORDER BY SUM(score) DESC) engagement_quartile
FROM socialbuzz
WHERE user_id IS NOT NULL
GROUP BY user_id;

-- =============================================================
-- Business Question 4
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 5
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 6
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 7
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 8
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 9
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 10
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 11
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 12
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 13
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 14
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 15
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 16
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 17
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 18
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 19
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 20
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 21
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 22
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 23
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 24
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 25
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 26
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 27
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 28
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 29
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 30
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 31
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 32
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 33
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 34
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 35
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- =============================================================
-- Business Question 36
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 6;

-- =============================================================
-- Business Question 37
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 7;

-- =============================================================
-- Business Question 38
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 8;

-- =============================================================
-- Business Question 39
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 9;

-- =============================================================
-- Business Question 40
-- =============================================================
SELECT
category,
content_type,
SUM(score) AS total_score,
AVG(score) AS avg_score,
COUNT(*) AS total_reactions
FROM socialbuzz
GROUP BY category, content_type
ORDER BY total_score DESC
LIMIT 5;

-- Window Function Examples
SELECT
content_id,
score,
ROW_NUMBER() OVER(ORDER BY score DESC) AS row_num,
RANK() OVER(ORDER BY score DESC) AS rnk,
DENSE_RANK() OVER(ORDER BY score DESC) AS dense_rnk
FROM socialbuzz;

-- Running Total
SELECT DATE_TRUNC('month',date_time) month,
SUM(score) engagement,
SUM(SUM(score)) OVER(ORDER BY DATE_TRUNC('month',date_time))
AS running_total
FROM socialbuzz
GROUP BY month;


-- Rolling 3 Month Average
SELECT DATE_TRUNC('month',date_time) month,
SUM(score) engagement,
AVG(SUM(score)) OVER(
ORDER BY DATE_TRUNC('month',date_time)
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
) rolling_avg
FROM socialbuzz
GROUP BY month;
