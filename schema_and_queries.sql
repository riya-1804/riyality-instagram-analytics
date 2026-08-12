-- =========================================================
-- Riyality Instagram Content Performance Analysis
-- Schema + Analysis Queries
-- Dataset: 30 Reels, Dec 2025 - Jul 2026
-- =========================================================

-- Note: date_posted is stored as DD-MM-YYYY (text), not YYYY-MM-DD.
-- Queries below account for this using substr().

CREATE TABLE posts (
    post_id INTEGER PRIMARY KEY,
    date_posted DATE,            -- format: DD-MM-YYYY
    post_type TEXT,              -- Reel / Photo / Carousel
    content_theme TEXT,          -- Social Commentary / Corporate Humor / Food / Beauty / Brand Collab / Lifestyle / Dance
    views INTEGER,
    reach INTEGER,
    non_follower_reach_pct REAL,
    likes INTEGER,
    comments INTEGER,
    saves INTEGER,
    shares INTEGER,
    reposts INTEGER,
    skip_rate_pct REAL,
    avg_watch_time_sec REAL,
    day_of_week TEXT
);


-- =========================================================
-- Analysis Queries
-- =========================================================

-- Q1: Which content theme drives the highest average non-follower reach?
SELECT
    content_theme,
    ROUND(AVG(reach), 0) AS avg_reach,
    ROUND(AVG(non_follower_reach_pct), 1) AS avg_non_follower_reach_pct,
    COUNT(*) AS num_posts
FROM posts
GROUP BY content_theme
ORDER BY avg_non_follower_reach_pct DESC;


-- Q2: Does post type affect engagement rate?
-- (Dataset turned out to be 100% Reels — see README limitations)
SELECT
    post_type,
    ROUND(AVG(1.0 * (likes + comments + saves + shares + IFNULL(reposts, 0)) / reach) * 100, 2) AS avg_engagement_rate_pct,
    COUNT(*) AS num_posts
FROM posts
GROUP BY post_type
ORDER BY avg_engagement_rate_pct DESC;


-- Q3: Best day of week to post, by average reach
SELECT
    day_of_week,
    ROUND(AVG(reach), 0) AS avg_reach,
    COUNT(*) AS num_posts
FROM posts
GROUP BY day_of_week
ORDER BY avg_reach DESC;


-- Q4: Which content theme has the lowest skip rate (most "sticky") on Reels?
SELECT
    content_theme,
    ROUND(AVG(skip_rate_pct), 1) AS avg_skip_rate_pct,
    COUNT(*) AS num_reels
FROM posts
WHERE skip_rate_pct IS NOT NULL
GROUP BY content_theme
ORDER BY avg_skip_rate_pct ASC;


-- Q5: Top 5 posts by save rate (saves / reach)
SELECT
    post_id,
    date_posted,
    content_theme,
    ROUND(1.0 * saves / reach * 100, 2) AS save_rate_pct,
    reach,
    saves
FROM posts
ORDER BY save_rate_pct DESC
LIMIT 5;


-- Q6: Month-over-month reach trend
-- date_posted is DD-MM-YYYY text, so we extract MM-YYYY and sort chronologically
SELECT
    substr(date_posted, 4, 7) AS month,
    ROUND(AVG(reach), 0) AS avg_reach,
    COUNT(*) AS num_posts
FROM posts
GROUP BY month
ORDER BY substr(date_posted, 7, 4) || substr(date_posted, 4, 2);


-- Q7: Do Reels with higher average watch time also get higher reach?
SELECT
    CASE
        WHEN avg_watch_time_sec >= 12 THEN 'High watch time (12s+)'
        WHEN avg_watch_time_sec >= 8 THEN 'Medium watch time (8-12s)'
        ELSE 'Low watch time (<8s)'
    END AS watch_time_bucket,
    ROUND(AVG(reach), 0) AS avg_reach,
    COUNT(*) AS num_reels
FROM posts
WHERE avg_watch_time_sec IS NOT NULL
GROUP BY watch_time_bucket
ORDER BY avg_reach DESC;
