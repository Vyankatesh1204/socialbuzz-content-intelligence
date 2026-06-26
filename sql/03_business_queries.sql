-- SocialBuzz Analytics SQL

DROP TABLE IF EXISTS socialbuzz;
CREATE TABLE socialbuzz(
 row_id INT PRIMARY KEY,
 date_time TIMESTAMP,
 content_id VARCHAR(50),
 user_id VARCHAR(50),
 reaction_type VARCHAR(50),
 content_type VARCHAR(50),
 category VARCHAR(100),
 sentiment VARCHAR(30),
 score NUMERIC(10,2),
 category_id INT
);

CREATE INDEX idx_category ON socialbuzz(category);
CREATE INDEX idx_sentiment ON socialbuzz(sentiment);
CREATE INDEX idx_content_type ON socialbuzz(content_type);
CREATE INDEX idx_datetime ON socialbuzz(date_time);

-- COPY socialbuzz FROM '/path/socialbuzz_cleaned.csv' DELIMITER ',' CSV HEADER;


-- Q1: Total Records
SELECT COUNT(*) AS total_records FROM socialbuzz;


-- Q2: Total Engagement
SELECT SUM(score) AS total_engagement FROM socialbuzz;


-- Q3: Average Score
SELECT ROUND(AVG(score),2) AS avg_score FROM socialbuzz;


-- Q4: Category Performance
SELECT category,SUM(score) engagement FROM socialbuzz GROUP BY category ORDER BY engagement DESC;


-- Q5: Content Type
SELECT content_type,SUM(score) engagement FROM socialbuzz GROUP BY content_type ORDER BY engagement DESC;


-- Q6: Sentiment
SELECT sentiment,COUNT(*) reactions,SUM(score) engagement FROM socialbuzz GROUP BY sentiment ORDER BY engagement DESC;


-- Q7: Reaction Type
SELECT reaction_type,SUM(score) engagement FROM socialbuzz GROUP BY reaction_type ORDER BY engagement DESC;


-- Q8: Monthly Trend
SELECT DATE_TRUNC('month',date_time) month,SUM(score) engagement FROM socialbuzz GROUP BY month ORDER BY month;


-- Q9: Top Users
SELECT user_id,SUM(score) engagement FROM socialbuzz WHERE user_id IS NOT NULL GROUP BY user_id ORDER BY engagement DESC LIMIT 10;


-- Q10: Rank Categories
SELECT category,SUM(score) engagement,RANK() OVER(ORDER BY SUM(score) DESC) rnk FROM socialbuzz GROUP BY category;


-- Q11: Dense Rank
SELECT content_type,SUM(score) engagement,DENSE_RANK() OVER(ORDER BY SUM(score) DESC) rnk FROM socialbuzz GROUP BY content_type;


-- Q12: Running Total
SELECT DATE_TRUNC('month',date_time) month,SUM(score) engagement,SUM(SUM(score)) OVER(ORDER BY DATE_TRUNC('month',date_time)) running_total FROM socialbuzz GROUP BY month ORDER BY month;


-- Q13: Moving Average
SELECT DATE_TRUNC('month',date_time) month,SUM(score) engagement,AVG(SUM(score)) OVER(ORDER BY DATE_TRUNC('month',date_time) ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) moving_avg FROM socialbuzz GROUP BY month ORDER BY month;


-- Q14: Category x Sentiment
SELECT category,sentiment,SUM(score) engagement FROM socialbuzz GROUP BY category,sentiment;


-- Q15: Positive Percentage
SELECT ROUND(100.0*COUNT(*) FILTER(WHERE sentiment='positive')/COUNT(*),2) positive_pct FROM socialbuzz;


-- Q16: Average by Content
SELECT content_type,ROUND(AVG(score),2) avg_score FROM socialbuzz GROUP BY content_type ORDER BY avg_score DESC;


-- Q17: Highest Scoring Content
SELECT content_id,SUM(score) engagement FROM socialbuzz GROUP BY content_id ORDER BY engagement DESC LIMIT 10;


-- Q18: Executive KPI
SELECT COUNT(*) total_records,COUNT(DISTINCT user_id) unique_users,COUNT(DISTINCT content_id) unique_content,SUM(score) total_engagement,ROUND(AVG(score),2) avg_score FROM socialbuzz;
