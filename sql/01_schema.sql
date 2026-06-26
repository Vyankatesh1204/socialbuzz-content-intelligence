
-- ==========================================================
-- 01_schema.sql
-- SocialBuzz Analytics - PostgreSQL Schema
-- ==========================================================

DROP TABLE IF EXISTS socialbuzz CASCADE;

CREATE TABLE socialbuzz(
    row_id          INTEGER PRIMARY KEY,
    date_time       TIMESTAMP NOT NULL,
    content_id      VARCHAR(50) NOT NULL,
    user_id         VARCHAR(50),
    reaction_type   VARCHAR(50) NOT NULL,
    content_type    VARCHAR(50) NOT NULL,
    category        VARCHAR(100) NOT NULL,
    sentiment       VARCHAR(30) NOT NULL CHECK (sentiment IN ('positive','neutral','negative')),
    score           NUMERIC(10,2) NOT NULL CHECK (score >= 0),
    category_id     INTEGER NOT NULL
);

COMMENT ON TABLE socialbuzz IS 'Master fact table for SocialBuzz engagement analytics';

CREATE INDEX idx_sb_datetime      ON socialbuzz(date_time);
CREATE INDEX idx_sb_category      ON socialbuzz(category);
CREATE INDEX idx_sb_sentiment     ON socialbuzz(sentiment);
CREATE INDEX idx_sb_content_type  ON socialbuzz(content_type);
CREATE INDEX idx_sb_reaction_type ON socialbuzz(reaction_type);
CREATE INDEX idx_sb_user          ON socialbuzz(user_id);
CREATE INDEX idx_sb_content       ON socialbuzz(content_id);

-- Example import
-- COPY socialbuzz
-- FROM '/absolute/path/socialbuzz_cleaned.csv'
-- DELIMITER ','
-- CSV HEADER;

-- Verify
SELECT COUNT(*) AS total_records FROM socialbuzz;
SELECT MIN(date_time) AS start_date,
       MAX(date_time) AS end_date
FROM socialbuzz;
