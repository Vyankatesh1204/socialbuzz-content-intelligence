
# SocialBuzz Analytics - Data Dictionary

## Project Overview
This document describes the structure of the SocialBuzz analytics dataset used for Python, SQL, and Power BI analysis.

---

## Table: socialbuzz

| Column | Data Type | Description |
|--------|-----------|-------------|
| row_id | INTEGER | Unique row identifier |
| date_time | TIMESTAMP | Date and time of reaction |
| content_id | VARCHAR(50) | Unique content identifier |
| user_id | VARCHAR(50) | User identifier (nullable) |
| reaction_type | VARCHAR(50) | Type of reaction (Like, Love, etc.) |
| content_type | VARCHAR(50) | Content format (Photo, Video, etc.) |
| category | VARCHAR(100) | Content category |
| sentiment | VARCHAR(30) | Positive / Neutral / Negative |
| score | NUMERIC(10,2) | Engagement score assigned to the reaction |
| category_id | INTEGER | Category identifier |

---

## Primary Key
- row_id

## Recommended Indexes
- category
- sentiment
- content_type
- date_time

---

## Business KPIs

1. Total Engagement
2. Average Engagement Score
3. Positive Sentiment %
4. Top Performing Category
5. Best Content Type
6. Monthly Engagement Trend
7. Peak Engagement Hour
8. Most Active Users
9. Category vs Sentiment Performance
10. Reaction Type Distribution

---

## Business Questions

- Which categories drive the highest engagement?
- Which content format performs best?
- Which sentiment contributes the most engagement?
- What are the peak posting hours?
- Which day generates the highest engagement?
- Which users contribute the most interactions?
- Which categories consistently perform well over time?
- What percentage of reactions are positive?
- How does engagement change month over month?
- Which content should the business prioritize?

---

## Project Pipeline

Raw Excel Files
      ↓
Python (Cleaning + EDA + Feature Engineering)
      ↓
SQL (Business Analysis)
      ↓
Power BI Dashboard
      ↓
Business Recommendations
